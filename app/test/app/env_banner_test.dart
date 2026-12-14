import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zaka/app/app.dart';
import 'package:zaka/app/flavor.dart';

/// Par défaut, le bandeau « DEV » s'affiche. Les sites, l'APK et l'AAB se compilent avec
/// `ENV_MARKS=false` (`config/dev.json`) : relancer ce test avec la même option vérifie qu'il disparaît.
void main() {
  const envMarks = bool.fromEnvironment('ENV_MARKS', defaultValue: true);

  // Sans le bandeau de debug de MaterialApp, qui est lui aussi un Banner.
  Widget app(Flavor flavor) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: EnvBanner(flavor: flavor, child: const SizedBox()),
  );

  testWidgets('bandeau DEV, sauf avec ENV_MARKS=false', (tester) async {
    await tester.pumpWidget(app(Flavor.dev));
    expect(find.byType(Banner), envMarks ? findsOneWidget : findsNothing);
  });
}
