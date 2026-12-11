import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

import 'firebase_options_dev.dart' as dev;
import 'flavor.dart';

/// Options Firebase.
///
/// - avec les émulateurs (par défaut) : projet local `demo-zaka`, sans compte Google ;
/// - sur le vrai projet (`--dart-define=USE_EMULATORS=false`) : `zaka-dev-01`, le seul projet
///   Firebase de ZAKA (il deviendra la production).
///
/// Pour régénérer `firebase_options_dev.dart`, lancer depuis `app/` :
///   `flutterfire configure --project=zaka-dev-01 --platforms=android,web
///    --android-package-name=com.zaka.app.dev --out=lib/app/firebase_options_dev.dart
///    --android-out=android/app/src/dev/google-services.json`
FirebaseOptions firebaseOptionsFor(Flavor flavor) =>
    flavor.useEmulators ? _demo : dev.DefaultFirebaseOptions.currentPlatform;

/// Valeurs factices acceptées par les émulateurs (projet "demo-*").
FirebaseOptions get _demo => FirebaseOptions(
  apiKey: 'demo-api-key',
  appId: kIsWeb ? '1:000000000000:web:0000000000000000' : '1:000000000000:android:0000000000000000',
  messagingSenderId: '000000000000',
  projectId: 'demo-zaka',
  storageBucket: 'demo-zaka.appspot.com',
);
