import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:zaka/features/auth/data/auth_repository.dart';
import 'package:zaka/features/auth/presentation/account_gate.dart';
import 'package:zaka/l10n/app_localizations.dart';

class _FakeUser extends Fake implements User {}

/// Un visiteur consulte tout sans compte ; une action réservée lui propose d'en créer un.
void main() {
  Widget app({required User? user, required Widget Function(BuildContext, WidgetRef) home}) {
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (_, _) => Consumer(builder: (context, ref, _) => home(context, ref))),
        GoRoute(
          path: '/connexion',
          builder: (_, state) => Scaffold(body: Text('connexion ${state.uri.queryParameters['mode'] ?? ''}')),
        ),
      ],
    );
    return ProviderScope(
      overrides: [authStateProvider.overrideWith((ref) => Stream.value(user))],
      child: MaterialApp.router(
        locale: const Locale('fr'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    );
  }

  Widget actionButton(BuildContext context, WidgetRef ref, ValueSetter<bool> result) => Scaffold(
    body: TextButton(
      onPressed: () async => result(await requireAccount(context, ref, AccountReason.book)),
      child: const Text('Réserver'),
    ),
  );

  testWidgets('visiteur : invitation à créer un compte, puis page d\'inscription', (tester) async {
    bool? allowed;
    await tester.pumpWidget(app(user: null, home: (c, r) => actionButton(c, r, (v) => allowed = v)));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Réserver'));
    await tester.pumpAndSettle();
    expect(find.text('Créez votre compte'), findsOneWidget);
    expect(find.textContaining('demande de réservation'), findsOneWidget);
    expect(allowed, isNull);

    await tester.tap(find.text('Créer un compte'));
    await tester.pumpAndSettle();
    expect(find.text('connexion inscription'), findsOneWidget);
    expect(allowed, isFalse);
  });

  testWidgets('membre : l\'action se fait directement', (tester) async {
    bool? allowed;
    await tester.pumpWidget(app(user: _FakeUser(), home: (c, r) => actionButton(c, r, (v) => allowed = v)));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Réserver'));
    await tester.pumpAndSettle();
    expect(allowed, isTrue);
    expect(find.text('Créez votre compte'), findsNothing);
  });

  Widget tab(BuildContext _, WidgetRef _) =>
      const MembersOnly(title: 'Demandes', reason: AccountReason.requests, child: Text('mes demandes'));

  testWidgets('onglet réservé : invitation pour le visiteur', (tester) async {
    await tester.pumpWidget(app(user: null, home: tab));
    await tester.pumpAndSettle();
    expect(find.text('Créez votre compte'), findsOneWidget);
    expect(find.text('mes demandes'), findsNothing);

    await tester.tap(find.text("J'ai déjà un compte"));
    await tester.pumpAndSettle();
    expect(find.text('connexion '), findsOneWidget);
  });

  testWidgets('onglet réservé : contenu pour le membre', (tester) async {
    await tester.pumpWidget(app(user: _FakeUser(), home: tab));
    await tester.pumpAndSettle();
    expect(find.text('mes demandes'), findsOneWidget);
  });
}
