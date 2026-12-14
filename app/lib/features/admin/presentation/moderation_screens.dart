import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../app/theme.dart';
import '../../../core/catalog.dart';
import '../../../core/links.dart';
import '../../../core/open_bytes.dart';
import '../../../core/widgets/listing_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/data/auth_repository.dart';
import '../../listings/domain/listing.dart';
import '../../listings/presentation/listing_labels.dart';
import '../../organizations/data/organization_repository.dart';
import '../../organizations/presentation/org_labels.dart';
import '../data/admin_repository.dart';
import '../data/moderation_repository.dart';
import 'admin_shell.dart';

final _date = DateFormat('d MMM yyyy, HH:mm', 'fr');
final _day = DateFormat('d MMM yyyy', 'fr');

enum _Queue { all, toVisit, toDecide }

/// File d'approbation des biens à louer ou à vendre. Un collaborateur se rend
/// sur place quand une visite est demandée ; un administrateur approuve ou refuse.
class ListingReviewScreen extends ConsumerStatefulWidget {
  const ListingReviewScreen({super.key});

  @override
  ConsumerState<ListingReviewScreen> createState() => _ListingReviewScreenState();
}

class _ListingReviewScreenState extends ConsumerState<ListingReviewScreen> {
  _Queue _queue = _Queue.all;

  @override
  Widget build(BuildContext context) {
    final pending = ref.watch(pendingListingsProvider);
    final isAdmin = ref.watch(staffRoleProvider).value == 'admin';
    return pending.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Chargement impossible : $e')),
      data: (items) {
        if (items.isEmpty) {
          return const EmptyState(icon: Icons.fact_check_outlined, title: 'Aucun bien en attente.');
        }
        final toVisit = items.where((p) => p.awaitsInspection).toList();
        final toDecide = items.where((p) => !p.awaitsInspection).toList();
        final shown = switch (_queue) {
          _Queue.all => items,
          _Queue.toVisit => toVisit,
          _Queue.toDecide => toDecide,
        };
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              "Vérifiez que l'annonce est réaliste (photos, prix, adresse), sans coordonnées dans le texte "
              'ni contenu trompeur. En cas de doute, demandez une visite sur place : le bien ne pourra être '
              "approuvé qu'après le compte rendu du collaborateur. "
              "${isAdmin ? 'Un refus est motivé : le publieur peut corriger.' : "L'approbation et le refus reviennent aux administrateurs."}",
            ),
            const SizedBox(height: 12),
            SegmentedButton<_Queue>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(value: _Queue.all, label: Text('Tous (${items.length})')),
                ButtonSegment(value: _Queue.toVisit, label: Text('Visite à faire (${toVisit.length})')),
                ButtonSegment(value: _Queue.toDecide, label: Text('À décider (${toDecide.length})')),
              ],
              selected: {_queue},
              onSelectionChanged: (s) => setState(() => _queue = s.first),
            ),
            const SizedBox(height: 16),
            if (shown.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 32),
                child: Center(child: Text('Aucun bien dans cette file.')),
              ),
            for (final p in shown) _ReviewCard(key: ValueKey(p.id), property: p, isAdmin: isAdmin),
          ],
        );
      },
    );
  }
}

class _ReviewCard extends ConsumerWidget {
  const _ReviewCard({super.key, required this.property, required this.isAdmin});

  final Property property;
  final bool isAdmin;

  Future<void> _decide(BuildContext context, WidgetRef ref, bool publish) async {
    String? note;
    if (!publish) {
      note = await askNote(
        context,
        title: "Refuser l'annonce",
        confirmLabel: 'Refuser',
        help: 'Le motif est envoyé au publieur, qui pourra corriger son annonce.',
      );
      if (note == null) return;
    }
    try {
      await ref.read(moderationRepositoryProvider).reviewListing(property.id, publish: publish, note: note);
      ref.invalidate(activityCountersProvider);
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(publish ? 'Annonce approuvée : elle est en ligne.' : 'Annonce refusée.')));
      }
    } catch (e) {
      if (context.mounted) showAdminError(context, e);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final palette = ZakaPalette.of(context);
    final p = property;
    final types = ref.watch(propertyTypesProvider).value ?? const <PropertyType>[];
    final amenities = ref.watch(amenitiesProvider).value ?? const <Amenity>[];
    final org = ref.watch(organizationProvider(p.orgId)).value;
    final phone = ref.watch(orgDetailsProvider(p.orgId)).value?.contact.phone ?? '';
    final address = [p.address, placeOf(p.district, p.city)].where((s) => s.trim().isNotEmpty).join(' · ');
    return Card.outlined(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (p.photos.isEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text('Aucune photo.', style: TextStyle(color: palette.muted, fontSize: 12.5)),
              )
            else ...[
              SizedBox(
                height: 140,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    for (final url in p.photos)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: SizedBox(width: 200, child: NetImage(url)),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],
            Text(p.title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            Text(
              [
                p.transactionLabel(l10n),
                if (p.propertyType.isNotEmpty) types.label(p.propertyType),
                p.priceLabel(l10n),
              ].join(' · '),
            ),
            if (p.description.isNotEmpty) ...[const SizedBox(height: 8), Text(p.description)],
            if (p.features.isNotEmpty) Text('Atouts : ${p.features.map(amenities.label).join(', ')}'),
            const SizedBox(height: 10),
            if (address.isNotEmpty) InfoRow(Icons.place_outlined, address),
            InfoRow(
              Icons.storefront_outlined,
              [p.orgName ?? p.orgId, if (org != null) org.type.label(l10n)].join(' · '),
            ),
            if (phone.isNotEmpty) InfoRow(Icons.call_outlined, phone, onTap: () => callPhone(phone)),
            if (p.submittedAt != null)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  'Envoyée le ${_date.format(p.submittedAt!)}',
                  style: TextStyle(color: palette.muted, fontSize: 12.5),
                ),
              ),
            const SizedBox(height: 14),
            _InspectionPanel(property: p, isAdmin: isAdmin),
            if (isAdmin) ...[
              const Divider(height: 28),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  FilledButton.icon(
                    style: FilledButton.styleFrom(minimumSize: const Size(0, 40)),
                    onPressed: p.awaitsInspection ? null : () => _decide(context, ref, true),
                    icon: const Icon(Icons.check),
                    label: const Text('Approuver'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => _decide(context, ref, false),
                    icon: const Icon(Icons.close),
                    label: const Text('Refuser'),
                  ),
                  if (p.awaitsInspection)
                    Text(
                      'Approbation possible après le compte rendu de la visite.',
                      style: TextStyle(color: palette.muted, fontSize: 12.5),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Visite sur place d'un bien en attente : demande, compte rendu, visites précédentes.
class _InspectionPanel extends ConsumerWidget {
  const _InspectionPanel({required this.property, required this.isAdmin});

  final Property property;
  final bool isAdmin;

  Future<void> _run(BuildContext context, WidgetRef ref, Future<void> Function() action, String done) async {
    try {
      await action();
      ref.invalidate(activityCountersProvider);
      if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(done)));
    } catch (e) {
      if (context.mounted) showAdminError(context, e);
    }
  }

  Future<void> _request(BuildContext context, WidgetRef ref) async {
    final instructions = await askNote(
      context,
      title: 'Demander une visite sur place',
      confirmLabel: 'Demander la visite',
      help:
          "Un collaborateur se rendra sur place avant l'approbation. Le publieur est prévenu qu'il sera contacté. "
          'Vous pouvez préciser ce qui doit être vérifié.',
      required: false,
    );
    if (instructions == null || !context.mounted) return;
    await _run(
      context,
      ref,
      () => ref.read(moderationRepositoryProvider).requestInspection(property.id, instructions: instructions),
      'Visite sur place demandée.',
    );
  }

  Future<void> _cancel(BuildContext context, WidgetRef ref) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Annuler la visite'),
        content: const Text("Le bien pourra être approuvé sans compte rendu de visite."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Garder la visite')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Annuler la visite')),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    await _run(
      context,
      ref,
      () => ref.read(moderationRepositoryProvider).cancelInspection(property.id),
      'Visite annulée.',
    );
  }

  Future<void> _report(BuildContext context, WidgetRef ref) async {
    final result = await showDialog<_VisitReport>(context: context, builder: (_) => const _VisitReportDialog());
    if (result == null || !context.mounted) return;
    await _run(
      context,
      ref,
      () => ref
          .read(moderationRepositoryProvider)
          .reportInspection(property.id, visitedOn: result.visitedOn, favorable: result.favorable, report: result.report),
      'Compte rendu enregistré.',
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final palette = ZakaPalette.of(context);
    final visits = ref.watch(inspectionsProvider(property.id)).value ?? const <Inspection>[];
    final currentId = property.inspection?.id;
    final current = visits.where((v) => v.id == currentId).firstOrNull;
    final earlier = visits.where((v) => v.id != currentId && v.status == InspectionStatus.done).toList();
    final muted = TextStyle(color: palette.muted, fontSize: 12.5);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (property.awaitsInspection)
          NoticeCard(
            icon: Icons.directions_walk,
            tone: Tone.peach,
            title: 'Visite sur place à faire',
            text: [
              if (current == null)
                "Un collaborateur doit se rendre sur place avant l'approbation."
              else
                'Demandée par ${current.requestedByName}'
                    '${current.requestedAt == null ? '' : ' le ${_date.format(current.requestedAt!)}'}.',
              if (current?.instructions != null) 'Consigne : ${current!.instructions}',
            ].join('\n'),
            action: Wrap(
              spacing: 8,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                FilledButton.icon(
                  style: FilledButton.styleFrom(minimumSize: const Size(0, 40)),
                  onPressed: () => _report(context, ref),
                  icon: const Icon(Icons.edit_note),
                  label: const Text('Enregistrer le compte rendu'),
                ),
                if (isAdmin)
                  TextButton(onPressed: () => _cancel(context, ref), child: const Text('Annuler la visite')),
              ],
            ),
          )
        else ...[
          if (current != null && current.status == InspectionStatus.done) _VisitSummary(visit: current),
          Align(
            alignment: Alignment.centerLeft,
            child: OutlinedButton.icon(
              onPressed: () => _request(context, ref),
              icon: const Icon(Icons.directions_walk),
              label: Text(current == null ? 'Demander une visite sur place' : 'Demander une nouvelle visite'),
            ),
          ),
        ],
        if (earlier.isNotEmpty) ...[
          const SizedBox(height: 12),
          Text('Visites précédentes', style: muted.copyWith(fontWeight: FontWeight.w700)),
          for (final v in earlier)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                '${v.visitedOn == null ? '' : '${_day.format(v.visitedOn!)} · '}'
                '${v.visitedByName ?? ''} · avis ${v.favorable == true ? 'favorable' : 'défavorable'}'
                '${v.report == null ? '' : ' : ${v.report}'}',
                style: muted,
              ),
            ),
        ],
      ],
    );
  }
}

/// Compte rendu d'une visite effectuée : date, collaborateur, avis et constat.
class _VisitSummary extends StatelessWidget {
  const _VisitSummary({required this.visit});

  final Inspection visit;

  @override
  Widget build(BuildContext context) {
    final favorable = visit.favorable == true;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: NoticeCard(
        icon: favorable ? Icons.verified_outlined : Icons.report_gmailerrorred,
        tone: favorable ? Tone.sage : Tone.danger,
        title: 'Visite sur place : avis ${favorable ? 'favorable' : 'défavorable'}',
        text: [
          [
            if (visit.visitedOn != null) 'Le ${_day.format(visit.visitedOn!)}',
            if (visit.visitedByName != null) 'par ${visit.visitedByName}',
          ].join(' '),
          if (visit.report != null) visit.report!,
        ].where((s) => s.isNotEmpty).join('\n'),
      ),
    );
  }
}

class _VisitReport {
  const _VisitReport(this.visitedOn, this.favorable, this.report);

  final DateTime visitedOn;
  final bool favorable;
  final String report;
}

/// Saisie du compte rendu par le collaborateur qui s'est rendu sur place.
class _VisitReportDialog extends StatefulWidget {
  const _VisitReportDialog();

  @override
  State<_VisitReportDialog> createState() => _VisitReportDialogState();
}

class _VisitReportDialogState extends State<_VisitReportDialog> {
  final _report = TextEditingController();
  DateTime _visitedOn = DateTime.now();
  bool? _favorable;

  @override
  void dispose() {
    _report.dispose();
    super.dispose();
  }

  Future<void> _pickDay() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _visitedOn,
      firstDate: now.subtract(const Duration(days: 90)),
      lastDate: now,
    );
    if (picked != null) setState(() => _visitedOn = picked);
  }

  @override
  Widget build(BuildContext context) {
    final favorable = _favorable;
    final ready = favorable != null && _report.text.trim().length >= 10;
    return AlertDialog(
      title: const Text('Compte rendu de visite'),
      content: SizedBox(
        width: 460,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Réservé à l'équipe : le publieur ne voit pas ce compte rendu."),
              const SizedBox(height: 14),
              OutlinedButton.icon(
                onPressed: _pickDay,
                icon: const Icon(Icons.event_outlined),
                label: Text('Visite du ${_day.format(_visitedOn)}'),
              ),
              const SizedBox(height: 14),
              SegmentedButton<bool>(
                emptySelectionAllowed: true,
                showSelectedIcon: false,
                segments: const [
                  ButtonSegment(value: true, icon: Icon(Icons.thumb_up_alt_outlined), label: Text('Avis favorable')),
                  ButtonSegment(
                    value: false,
                    icon: Icon(Icons.thumb_down_alt_outlined),
                    label: Text('Avis défavorable'),
                  ),
                ],
                selected: {?favorable},
                onSelectionChanged: (s) => setState(() => _favorable = s.firstOrNull),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _report,
                maxLines: 5,
                maxLength: 3000,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  labelText: 'Constat sur place',
                  hintText: 'Le bien existe-t-il ? Correspond-il aux photos, à l\'adresse et au descriptif ?',
                  alignLabelWithHint: true,
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Annuler')),
        FilledButton(
          onPressed: ready
              ? () => Navigator.pop(context, _VisitReport(_visitedOn, favorable, _report.text.trim()))
              : null,
          child: const Text('Enregistrer'),
        ),
      ],
    );
  }
}

/// Suspension (ou rétablissement) d'une annonce signalée.
Future<void> moderateFromReport(BuildContext context, WidgetRef ref, ListingKind kind, String id) async {
  final repo = ref.read(moderationRepositoryProvider);
  try {
    final status = await repo.listingStatus(kind, id);
    if (status == null) {
      if (context.mounted) showAdminError(context, 'Annonce introuvable (supprimée ?).');
      return;
    }
    if (!context.mounted) return;
    final suspended = status == 'suspended';
    final note = await askNote(
      context,
      title: suspended ? "Rétablir l'annonce" : "Suspendre l'annonce",
      confirmLabel: suspended ? 'Rétablir' : 'Suspendre',
      help: suspended
          ? "L'annonce retrouvera son état précédent."
          : "L'annonce est retirée du site et le publieur est prévenu avec ce motif.",
      required: !suspended,
    );
    if (note == null) return;
    await repo.moderateListing(kind, id, suspend: !suspended, note: note);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(suspended ? 'Annonce rétablie.' : 'Annonce suspendue.')));
    }
  } catch (e) {
    if (context.mounted) showAdminError(context, e);
  }
}

/// Lien public d'une annonce (le site utilise des adresses en `/#/page`).
String publicListingUrl(ListingKind kind, String id) => '$publicSiteUrl/#/${switch (kind) {
  ListingKind.hotel => 'hotel',
  ListingKind.property => 'bien',
  ListingKind.project => 'programme',
}}/$id';

/// Litiges : export du dossier d'une réservation ou d'une demande de contact (tracé).
class DisputesScreen extends ConsumerStatefulWidget {
  const DisputesScreen({super.key});

  @override
  ConsumerState<DisputesScreen> createState() => _DisputesScreenState();
}

class _DisputesScreenState extends ConsumerState<DisputesScreen> {
  final _id = TextEditingController();
  bool _booking = true;
  AdminRecord? _found;
  bool _busy = false;

  @override
  void dispose() {
    _id.dispose();
    super.dispose();
  }

  Future<void> _search() async {
    setState(() => _busy = true);
    try {
      final record = await ref
          .read(moderationRepositoryProvider)
          .request(_booking ? 'bookingRequests' : 'leads', _id.text.trim());
      setState(() => _found = record);
      if (record == null && mounted) showAdminError(context, 'Aucune demande avec cet identifiant.');
    } catch (e) {
      if (mounted) showAdminError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _export() async {
    final reason = await askNote(
      context,
      title: 'Exporter le dossier',
      confirmLabel: 'Exporter',
      help: "Motif de l'export (réclamation, demande d'une autorité…). Il est tracé.",
    );
    if (reason == null || reason.length < 3) return;
    setState(() => _busy = true);
    try {
      final path = await ref.read(moderationRepositoryProvider).exportDispute(booking: _booking, id: _found!.id, reason: reason);
      await _open(path);
    } catch (e) {
      if (mounted) showAdminError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _open(String path) async {
    final bytes = await ref.read(moderationRepositoryProvider).exportBytes(path);
    await openBytes(bytes, 'application/json');
  }

  @override
  Widget build(BuildContext context) {
    final exports = ref.watch(disputeExportsProvider).value ?? const <AdminRecord>[];
    final found = _found;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          "ZAKA n'arbitre pas les litiges entre clients et professionnels : elle fournit les informations "
          'utiles (historique, messages, dates). Chaque export est tracé.',
        ),
        const SizedBox(height: 16),
        SegmentedButton<bool>(
          segments: const [
            ButtonSegment(value: true, label: Text('Réservation')),
            ButtonSegment(value: false, label: Text('Demande de contact')),
          ],
          selected: {_booking},
          onSelectionChanged: (s) => setState(() {
            _booking = s.first;
            _found = null;
          }),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _id,
                decoration: const InputDecoration(labelText: 'Identifiant de la demande'),
                onSubmitted: (_) => _search(),
              ),
            ),
            const SizedBox(width: 8),
            FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size(0, 52)),
              onPressed: _busy ? null : _search,
              child: const Text('Chercher'),
            ),
          ],
        ),
        if (found != null)
          Card.outlined(
            margin: const EdgeInsets.only(top: 16),
            child: ListTile(
              title: Text(_booking
                  ? '${found.str('hotelName')} · ${found.data['clientSnapshot']?['name'] ?? ''}'
                  : '${found.str('targetTitle')} · ${found.data['clientSnapshot']?['name'] ?? ''}'),
              subtitle: Text('Statut : ${found.str('status')} · créée le '
                  '${found.date('createdAt') == null ? '?' : _date.format(found.date('createdAt')!)}'),
              trailing: FilledButton.tonal(onPressed: _busy ? null : _export, child: const Text('Exporter')),
            ),
          ),
        const SizedBox(height: 24),
        Text('Exports récents', style: Theme.of(context).textTheme.titleMedium),
        for (final e in exports)
          ListTile(
            leading: const Icon(Icons.description_outlined),
            title: Text(e.str('targetRef') ?? ''),
            subtitle: Text('${e.str('reason') ?? ''}\n'
                '${e.date('at') == null ? '' : _date.format(e.date('at')!)} · par ${e.str('requestedBy')}'),
            isThreeLine: true,
            trailing: IconButton(
              tooltip: 'Ouvrir',
              icon: const Icon(Icons.open_in_new),
              onPressed: () => _open(e.str('path')!).catchError((Object err) {
                if (context.mounted) showAdminError(context, err);
              }),
            ),
          ),
      ],
    );
  }
}

/// Ouvre l'annonce publique dans un nouvel onglet.
Future<void> openPublicListing(ListingKind kind, String id) => openExternal(publicListingUrl(kind, id));
