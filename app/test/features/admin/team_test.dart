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
  _FakeAdminRepository({this.grant = RoleGrant.granted, this.access = StaffAccess.none});

  final RoleGrant grant;
  final StaffAccess access;
  final calls = <(String, String)>[];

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
