import 'package:flutter_test/flutter_test.dart';
import 'package:zaka/app/router.dart';

/// Tout se consulte sans compte, y compris les programmes neufs.
void main() {
  test('pages ouvertes aux visiteurs', () {
    for (final path in ['/', '/hotels', '/hotel/h1', '/immobilier', '/bien/b1', '/programme/p1', '/compte', '/cgu']) {
      expect(needsAccount(path), isFalse, reason: path);
    }
  });

  test('pages réservées aux membres', () {
    for (final path in ['/pro', '/pro/o1/annonces', '/reservations/r1', '/contacts/c1', '/paiement/x', '/compte/notifications']) {
      expect(needsAccount(path), isTrue, reason: path);
    }
  });
}
