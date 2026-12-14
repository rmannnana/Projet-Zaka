import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zaka/features/account/domain/user_profile.dart';
import 'package:zaka/features/admin/data/admin_repository.dart';
import 'package:zaka/features/admin/presentation/forbidden_screen.dart';
import 'package:zaka/features/admin/presentation/team_screen.dart';
import 'package:zaka/features/auth/data/auth_repository.dart';
import 'package:zaka/l10n/app_localizations.dart';

class _FakeAdminRepository extends Fake implements AdminRepository {
  _FakeAdminRepository({
    this.grant = RoleGrant.granted,
    this.access = StaffAccess.none,
    this.candidate = const StaffCandidate(exists: true, displayName: 'Moussa T.', emailVerified: true),
  });

  final RoleGrant grant;
  final StaffAccess access;

  /// `null` : la vérification de l'adresse échoue.
  final StaffCandidate? candidate;
  final calls = <(String, String)>[];
  final lookups = <String>[];

  @override
  Future<StaffCandidate> findCandidate(String email) async {
    lookups.add(email);
    return candidate ?? (throw Exception('hors ligne'));
  }

  @override
  Future<RoleGrant> grantRole(String email, String role) async {
    calls.add((email, role));
    return grant;
  }

  @override
  Future<StaffAccess> claimAccess() async => access;
}

class _FakeAuthRepository extends Fake implements AuthRepository {
  @override
  Future<String?> staffRole({bool refresh = false}) => throw Exception('hors ligne');
}

void main() {
  Widget app(_FakeAdminRepository repo, Widget child, {List<AdminRecord> invites = const []}) => ProviderScope(
    overrides: [
      adminRepositoryProvider.overrideWithValue(repo),
      authRepositoryProvider.overrideWithValue(_FakeAuthRepository()),
      authStateProvider.overrideWith((ref) => Stream.value(null)),
      staffProvider.overrideWith(
        (ref) => Stream.value(const [
          UserProfile(id: 'awa', displayName: 'Awa K.', email: 'awa@exemple.bf', staffRole: 'admin'),
        ]),
      ),
      staffInvitesProvider.overrideWith((ref) => Stream.value(invites)),
    ],
    child: MaterialApp(
      locale: const Locale('fr'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: child),
    ),
  );

  testWidgets('modérateur : accordé directement avec l\'adresse saisie', (tester) async {
    final repo = _FakeAdminRepository();
    await tester.pumpWidget(app(repo, const TeamScreen()));
    await tester.pumpAndSettle();
    expect(find.text('Awa K.'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), ' Moussa@Exemple.BF ');
    await tester.tap(find.text('Accorder le rôle'));
    await tester.pumpAndSettle();
    expect(repo.calls, [('moussa@exemple.bf', 'moderator')]);
    expect(find.text('Rôle accordé'), findsOneWidget);
  });

  testWidgets('administrateur : demande une confirmation, puis attend si la personne n\'a pas de compte', (
    tester,
  ) async {
    final repo = _FakeAdminRepository(grant: RoleGrant.pending);
    await tester.pumpWidget(app(repo, const TeamScreen()));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField), 'moussa@exemple.bf');
    await tester.tap(find.byType(RadioListTile<String>).first);
    await tester.tap(find.text('Accorder le rôle'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Annuler'));
    await tester.pumpAndSettle();
    expect(repo.calls, isEmpty);

    await tester.tap(find.text('Accorder le rôle'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Nommer administrateur'));
    await tester.pumpAndSettle();
    expect(repo.calls, [('moussa@exemple.bf', 'admin')]);
    expect(find.text('Rôle en attente'), findsOneWidget);
  });

  testWidgets('le compte est vérifié pendant la saisie, une fois par adresse', (tester) async {
    final repo = _FakeAdminRepository();
    await tester.pumpWidget(app(repo, const TeamScreen()));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField), 'mou');
    await tester.pump(const Duration(seconds: 1));
    expect(repo.lookups, isEmpty);

    await tester.enterText(find.byType(TextFormField), 'moussa@exemple.b');
    await tester.pump(const Duration(milliseconds: 200));
    await tester.enterText(find.byType(TextFormField), 'moussa@exemple.bf');
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();
    expect(repo.lookups, ['moussa@exemple.bf']);
    expect(find.text('Compte trouvé : Moussa T.'), findsOneWidget);
    expect(find.textContaining('actif tout de suite'), findsOneWidget);
    expect(repo.calls, isEmpty);

    // Adresse modifiée : le résultat précédent ne reste pas affiché.
    await tester.enterText(find.byType(TextFormField), 'moussa@exemple.bfa');
    await tester.pump();
    expect(find.text('Compte trouvé : Moussa T.'), findsNothing);
  });

  testWidgets('adresse inconnue : signalée, puis confirmée avant de mettre le rôle en attente', (tester) async {
    final repo = _FakeAdminRepository(grant: RoleGrant.pending, candidate: const StaffCandidate(exists: false));
    await tester.pumpWidget(app(repo, const TeamScreen()));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'mousa@exemple.bf');
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();
    expect(find.text('Aucun compte avec cette adresse'), findsOneWidget);

    await tester.tap(find.text('Accorder le rôle'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Annuler'));
    await tester.pumpAndSettle();
    expect(repo.calls, isEmpty);

    await tester.tap(find.text('Accorder le rôle'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mettre le rôle en attente'));
    await tester.pumpAndSettle();
    expect(repo.calls, [('mousa@exemple.bf', 'moderator')]);
  });

  testWidgets('rôle déjà donné ou propre compte : expliqué, rien n\'est envoyé', (tester) async {
    for (final (candidate, message) in const [
      (StaffCandidate(exists: true, emailVerified: true, role: 'moderator'), 'Cette personne est déjà modérateur.'),
      (StaffCandidate(exists: true, role: 'admin', isSelf: true), 'Vous ne pouvez pas modifier votre propre rôle.'),
    ]) {
      final repo = _FakeAdminRepository(candidate: candidate);
      await tester.pumpWidget(const SizedBox());
      await tester.pumpWidget(app(repo, const TeamScreen()));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField), 'awa@exemple.bf');
      await tester.tap(find.text('Accorder le rôle'));
      await tester.pumpAndSettle();
      expect(find.text(message), findsOneWidget);
      expect(repo.calls, isEmpty);
    }
  });

  testWidgets('vérification impossible : le rôle peut quand même être donné', (tester) async {
    final repo = _FakeAdminRepository(candidate: null);
    await tester.pumpWidget(app(repo, const TeamScreen()));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'moussa@exemple.bf');
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();
    expect(find.text('Vérification impossible'), findsOneWidget);
    await tester.tap(find.text('Accorder le rôle'));
    await tester.pumpAndSettle();
    expect(repo.calls, [('moussa@exemple.bf', 'moderator')]);
  });

  testWidgets('une adresse mal saisie n\'est pas envoyée', (tester) async {
    final repo = _FakeAdminRepository();
    await tester.pumpWidget(app(repo, const TeamScreen()));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'moussa@exemple');
    await tester.tap(find.text('Accorder le rôle'));
    await tester.pumpAndSettle();
    expect(repo.calls, isEmpty);
    expect(find.text('Adresse e-mail invalide.'), findsOneWidget);
  });

  testWidgets('connexion sans rôle : adresse à confirmer, ou accès refusé', (tester) async {
    await tester.pumpWidget(app(_FakeAdminRepository(access: StaffAccess.unverified), const AdminForbiddenScreen()));
    await tester.pumpAndSettle();
    expect(find.text('Confirmez votre adresse e-mail'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(app(_FakeAdminRepository(), const AdminForbiddenScreen()));
    await tester.pumpAndSettle();
    expect(find.text("Accès réservé à l'équipe ZAKA."), findsOneWidget);
  });

  testWidgets('rôle donné mais session non renouvelée : l\'écran ne tourne pas sans fin', (tester) async {
    await tester.pumpWidget(app(_FakeAdminRepository(access: StaffAccess.granted), const AdminForbiddenScreen()));
    await tester.pumpAndSettle();
    expect(find.text('Votre accès est prêt'), findsOneWidget);
  });
}
