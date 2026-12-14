import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Les textes juridiques sont affichés tels quels dans l'app et sur le site.
void main() {
  for (final name in ['cgu', 'confidentialite']) {
    test('$name : daté, sans champ à compléter ni émoji', () {
      final text = File('assets/legal/$name.txt').readAsStringSync();
      expect(text, contains('Dernière mise à jour : '));
      expect(text, isNot(matches(RegExp(r'\[[^\]]+\]'))));
      expect(text, isNot(matches(RegExp(r'[\u{1F000}-\u{1FAFF}\u{2600}-\u{27BF}]', unicode: true))));
    });
  }
}
