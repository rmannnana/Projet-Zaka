import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zaka/features/organizations/domain/organization.dart';

void main() {
  test('lit un particulier propriétaire depuis Firestore', () {
    final org = Organization.fromJson({
      'id': 'org1',
      'type': 'individual_owner',
      'name': 'Awa Ouédraogo',
      'contact': {'city': 'ouagadougou'},
      'verification': {'status': 'verified'},
      'createdAt': Timestamp.fromDate(DateTime.utc(2026, 11, 20)),
    });

    expect(org.id, 'org1');
    expect(org.type, OrgType.individualOwner);
    expect(org.type.requiresDocuments, isFalse);
    expect(org.isVerified, isTrue);
    expect(org.canPublishProperties, isTrue);
    expect(org.canPublishHotels, isFalse);
    expect(org.contact.country, 'BF');
    expect(org.createdAt?.toUtc(), DateTime.utc(2026, 11, 20));
  });

  test('lit la partie privée, même incomplète', () {
    expect(OrgDetails.fromJson({'id': 'details'}).contact.phone, '');

    final details = OrgDetails.fromJson({
      'contact': {'phone': '+22670000000', 'address': 'Zone du Bois'},
      'legal': {'ifuNumber': '00012345A'},
      'verification': {
        'documents': {'ifu': 'private/verification/org1/ifu_1.pdf'},
        'note': 'RCCM illisible',
      },
    });
    expect(details.contact.phone, '+22670000000');
    expect(details.legal.ifuNumber, '00012345A');
    expect(details.review.documents.ifu, endsWith('ifu_1.pdf'));
    expect(details.review.note, 'RCCM illisible');
  });

  test('le document public ne porte ni téléphone, ni identifiants, ni pièces', () {
    const org = Organization(
      type: OrgType.agency,
      name: 'Faso Immo',
      contact: OrgContact(city: 'Ouagadougou'),
    );
    final json = org.toJson();
    expect(json.keys, isNot(contains('legal')));
    expect((json['contact'] as Map).keys, unorderedEquals(['city', 'country']));
    expect((json['verification'] as Map).keys, everyElement(isIn(['status', 'submittedAt'])));
  });

  test("écrit les énumérations en snake_case et n'écrit pas l'id", () {
    const org = Organization(
      id: 'ignored',
      type: OrgType.hotel,
      name: 'Hôtel Laïco',
      contact: OrgContact(city: 'ouagadougou'),
    );
    final json = org.toJson();

    expect(json.containsKey('id'), isFalse);
    expect(json['type'], 'hotel');
    expect((json['verification'] as Map)['status'], 'draft');
  });
}
