import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme.dart';
import '../../../l10n/app_localizations.dart';
import '../data/auth_repository.dart';

/// Ce qu'un visiteur essaie de faire et qui demande un compte.
/// Tout le reste (accueil, recherche, fiches) se consulte sans compte.
enum AccountReason {
  book(Icons.event_available_outlined),
  contact(Icons.chat_bubble_outline),
  favorite(Icons.favorite_border),
  report(Icons.flag_outlined),
  requests(Icons.forum_outlined),
  notifications(Icons.notifications_none_rounded),
  pro(Icons.storefront_outlined);

  const AccountReason(this.icon);

  final IconData icon;

  String text(AppLocalizations l10n) => switch (this) {
    book => l10n.accountReasonBook,
    contact => l10n.accountReasonContact,
    favorite => l10n.accountReasonFavorite,
    report => l10n.accountReasonReport,
    requests => l10n.accountReasonRequests,
    notifications => l10n.accountReasonNotifications,
    pro => l10n.accountReasonPro,
  };
}

/// Page de connexion. [signUp] l'ouvre sur la création de compte. Sans [returnTo],
/// la page se ferme une fois connecté et l'on revient là où l'on était.
String signInLocation({bool signUp = false, String? returnTo}) {
  final params = {if (signUp) 'mode': 'inscription', 'retour': ?returnTo};
  return Uri(path: '/connexion', queryParameters: params.isEmpty ? null : params).toString();
}

/// Vrai si l'utilisateur est connecté. Sinon, explique pourquoi un compte est
/// nécessaire, propose d'en créer un (ou de se connecter) et renvoie faux.
Future<bool> requireAccount(BuildContext context, WidgetRef ref, AccountReason reason) async {
  if (await _currentUser(ref) != null) return true;
  if (!context.mounted) return false;
  final router = GoRouter.of(context);
  await showModalBottomSheet<void>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    builder: (sheet) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
        child: AccountRequiredPanel(
          reason: reason,
          onNavigate: (location) {
            Navigator.of(sheet).pop();
            router.push(location);
          },
        ),
      ),
    ),
  );
  return false;
}

/// Utilisateur connecté, en attendant la fin du chargement de la session si besoin.
Future<User?> _currentUser(WidgetRef ref) async {
  final auth = ref.read(authStateProvider);
  if (!auth.isLoading) return auth.value;
  // Écoute le temps de la lecture : un fournisseur sans écouteur est mis en pause.
  final sub = ref.listenManual(authStateProvider, (_, _) {});
  try {
    return await ref.read(authStateProvider.future);
  } finally {
    sub.close();
  }
}

/// Espace pro : compte demandé au visiteur.
Future<void> openProSpace(BuildContext context, WidgetRef ref) async {
  if (await requireAccount(context, ref, AccountReason.pro) && context.mounted) context.push('/pro');
}

/// Invitation à créer un compte : dans la feuille de [requireAccount], ou à la
/// place du contenu d'un onglet réservé aux membres (Demandes, Favoris).
class AccountRequiredPanel extends StatelessWidget {
  const AccountRequiredPanel({super.key, required this.reason, this.onNavigate});

  final AccountReason reason;

  /// Ouvre la page de connexion ; par défaut, `context.push`.
  final void Function(String location)? onNavigate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final palette = ZakaPalette.of(context);
    void open(String location) => onNavigate != null ? onNavigate!(location) : context.push(location);

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 420),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 76,
              height: 76,
              decoration: BoxDecoration(color: palette.mint, shape: BoxShape.circle),
              child: Icon(reason.icon, size: 34, color: palette.onMint),
            ),
          ),
          const SizedBox(height: 16),
          Text(l10n.accountRequiredTitle, textAlign: TextAlign.center, style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(
            reason.text(l10n),
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(color: palette.muted),
          ),
          const SizedBox(height: 6),
          Text(l10n.accountRequiredHint, textAlign: TextAlign.center, style: theme.textTheme.bodySmall),
          const SizedBox(height: 22),
          FilledButton(onPressed: () => open(signInLocation(signUp: true)), child: Text(l10n.signUp)),
          const SizedBox(height: 8),
          TextButton(onPressed: () => open(signInLocation()), child: Text(l10n.haveAccountSignIn)),
        ],
      ),
    );
  }
}

/// Onglet réservé aux membres : [child] si l'on est connecté, l'invitation sinon.
class MembersOnly extends ConsumerWidget {
  const MembersOnly({super.key, required this.title, required this.reason, required this.child});

  final String title;
  final AccountReason reason;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authStateProvider);
    if (auth.value != null) return child;
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: auth.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: AccountRequiredPanel(reason: reason),
              ),
            ),
    );
  }
}
