import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/firestore_json.dart';
import '../../account/data/user_repository.dart';
import '../../auth/data/auth_repository.dart';
import '../../listings/domain/listing.dart';
import '../../organizations/data/organization_repository.dart';
import '../../requests/data/requests_repository.dart' show dayKey;
import 'admin_repository.dart';

/// Adresse du site public, pour ouvrir une annonce depuis le back-office.
const publicSiteUrl = String.fromEnvironment('PUBLIC_SITE_URL', defaultValue: 'https://zaka-dev-01.web.app');

/// Visite sur place d'un bien en attente d'approbation
/// (document `properties/{id}/inspections/{inspectionId}`, réservé à l'équipe ZAKA).
class Inspection {
  const Inspection({
    required this.id,
    required this.status,
    this.requestedByName = '',
    this.requestedAt,
    this.instructions,
    this.visitedByName,
    this.visitedOn,
    this.favorable,
    this.report,
  });

  factory Inspection.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final d = doc.data() ?? const <String, dynamic>{};
    return Inspection(
      id: doc.id,
      status: InspectionStatus.values.asNameMap()[d['status']] ?? InspectionStatus.requested,
      requestedByName: d['requestedByName'] as String? ?? '',
      requestedAt: (d['requestedAt'] as Timestamp?)?.toDate(),
      instructions: d['instructions'] as String?,
      visitedByName: d['visitedByName'] as String?,
      visitedOn: DateTime.tryParse(d['visitedOn'] as String? ?? ''),
      favorable: d['favorable'] as bool?,
      report: d['report'] as String?,
    );
  }

  final String id;
  final InspectionStatus status;
  final String requestedByName;
  final DateTime? requestedAt;

  /// Consigne laissée au collaborateur qui se rend sur place.
  final String? instructions;
  final String? visitedByName;
  final DateTime? visitedOn;

  /// Avis du collaborateur après la visite.
  final bool? favorable;
  final String? report;
}

/// Modération des annonces et dossiers de litige (back-office).
class ModerationRepository {
  ModerationRepository(this._db, this._functions, this._storage);

  final FirebaseFirestore _db;
  final FirebaseFunctions _functions;
  final FirebaseStorage _storage;

  /// Biens à louer ou à vendre en attente d'approbation, dans l'ordre d'arrivée.
  Stream<List<Property>> watchPendingListings() => _db
      .collection('properties')
      .where('status', isEqualTo: 'pending_review')
      .orderBy('submittedAt')
      .limit(100)
      .snapshots()
      .map((s) => s.docs.map((d) => fromDoc(d, Property.fromJson)).toList());

  Future<void> reviewListing(String id, {required bool publish, String? note}) =>
      _functions.httpsCallable('reviewListing').call<void>({
        'kind': 'property',
        'id': id,
        'decision': publish ? 'publish' : 'reject',
        if (note != null && note.trim().isNotEmpty) 'note': note.trim(),
      });

  /// Visites sur place d'un bien, de la plus récente à la plus ancienne.
  Stream<List<Inspection>> watchInspections(String propertyId) => _db
      .collection('properties')
      .doc(propertyId)
      .collection('inspections')
      .orderBy('requestedAt', descending: true)
      .limit(10)
      .snapshots()
      .map((s) => s.docs.map(Inspection.fromDoc).toList());

  Future<void> _inspect(String propertyId, String action, [Map<String, dynamic> fields = const {}]) =>
      _functions.httpsCallable('inspectListing').call<void>({'id': propertyId, 'action': action, ...fields});

  /// Demande une visite sur place avant l'approbation ; [instructions] guide le collaborateur.
  Future<void> requestInspection(String propertyId, {String? instructions}) => _inspect(propertyId, 'request', {
    if (instructions != null && instructions.trim().isNotEmpty) 'instructions': instructions.trim(),
  });

  /// Renonce à la visite demandée (administrateurs).
  Future<void> cancelInspection(String propertyId) => _inspect(propertyId, 'cancel');

  /// Compte rendu du collaborateur qui s'est rendu sur place.
  Future<void> reportInspection(
    String propertyId, {
    required DateTime visitedOn,
    required bool favorable,
    required String report,
  }) => _inspect(propertyId, 'report', {
    'visitedOn': dayKey(visitedOn),
    'favorable': favorable,
    'report': report.trim(),
  });

  Future<void> moderateListing(ListingKind kind, String id, {required bool suspend, String? note}) =>
      _functions.httpsCallable('moderateListing').call<void>({
        'kind': kind.name,
        'id': id,
        'decision': suspend ? 'suspend' : 'reinstate',
        if (note != null && note.trim().isNotEmpty) 'note': note.trim(),
      });

  /// Statut actuel d'une annonce (null si introuvable).
  Future<String?> listingStatus(ListingKind kind, String id) async =>
      (await _db.collection(kind.collection).doc(id).get()).data()?['status'] as String?;

  /// Résumé d'une demande (réservation ou contact) avant export.
  Future<AdminRecord?> request(String collection, String id) async {
    final snap = await _db.collection(collection).doc(id).get();
    return snap.exists ? AdminRecord.fromDoc(snap) : null;
  }

  Future<String> exportDispute({required bool booking, required String id, required String reason}) async {
    final result = await _functions.httpsCallable('exportDisputeFile').call<Map<String, dynamic>>({
      'targetType': booking ? 'bookingRequest' : 'lead',
      'id': id,
      'reason': reason.trim(),
    });
    return result.data['path'] as String;
  }

  Stream<List<AdminRecord>> watchExports() => _db
      .collection('disputeExports')
      .orderBy('at', descending: true)
      .limit(50)
      .snapshots()
      .map((s) => s.docs.map(AdminRecord.fromDoc).toList());

  Future<Uint8List> exportBytes(String path) async {
    final data = await _storage.ref(path).getData(20 * 1024 * 1024);
    if (data == null) throw StateError('Fichier vide : $path');
    return data;
  }

  Future<int> _count(Query<Map<String, dynamic>> q) async => (await q.count().get()).count ?? 0;

  /// Compteurs d'activité du tableau de bord.
  Future<({int pendingListings, int inspectionsToDo, int openBookings, int newLeads, int published})>
  activity() async {
    final pending = _db.collection('properties').where('status', isEqualTo: 'pending_review');
    final r = await Future.wait([
      _count(pending),
      _count(pending.where('inspection.status', isEqualTo: 'requested')),
      _count(_db.collection('bookingRequests').where('status', whereIn: ['pending', 'info_requested'])),
      _count(_db.collection('leads').where('status', isEqualTo: 'new')),
      _count(_db.collection('hotels').where('status', isEqualTo: 'published')),
      _count(_db.collection('properties').where('status', isEqualTo: 'published')),
    ]);
    return (
      pendingListings: r[0],
      inspectionsToDo: r[1],
      openBookings: r[2],
      newLeads: r[3],
      published: r[4] + r[5],
    );
  }
}

final moderationRepositoryProvider = Provider<ModerationRepository>(
  (ref) => ModerationRepository(
    ref.watch(firestoreProvider),
    ref.watch(functionsProvider),
    ref.watch(storageProvider),
  ),
);

final pendingListingsProvider = StreamProvider.autoDispose<List<Property>>(
  (ref) => ref.watch(moderationRepositoryProvider).watchPendingListings(),
);

final inspectionsProvider = StreamProvider.autoDispose.family<List<Inspection>, String>(
  (ref, propertyId) => ref.watch(moderationRepositoryProvider).watchInspections(propertyId),
);

final disputeExportsProvider = StreamProvider.autoDispose<List<AdminRecord>>(
  (ref) => ref.watch(moderationRepositoryProvider).watchExports(),
);

final activityCountersProvider = FutureProvider.autoDispose(
  (ref) => ref.watch(moderationRepositoryProvider).activity(),
);
