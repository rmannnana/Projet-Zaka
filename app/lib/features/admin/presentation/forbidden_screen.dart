import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/listing_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/data/auth_repository.dart';
import '../data/admin_repository.dart';
import 'admin_shell.dart';

/// Personne connectée sans rôle. L'écran demande d'abord au serveur si un rôle
/// l'attend (donné par e-mail avant sa première connexion) ; sinon il explique
/// pourquoi l'accès est refusé.
class AdminForbiddenScreen extends ConsumerStatefulWidget {
  const AdminForbiddenScreen({super.key});

  @override
  ConsumerState<AdminForbiddenScreen> createState() => _AdminForbiddenScreenState();
}

class _AdminForbiddenScreenState extends ConsumerState<AdminForbiddenScreen> {
  /// Null pendant la vérification.
  StaffAccess? _access;
  bool _linkSent = false;

  @override
  void initState() {
    super.initState();
    _check();
  }

  Future<void> _check() async {
    var access = StaffAccess.none;
    try {
      access = await ref.read(adminRepositoryProvider).claimAccess();
    } catch (e) {
      if (mounted) showAdminError(context, e);
    }
    if (!mounted) return;
    if (access == StaffAccess.granted) {
      try {
        // Le nouveau rôle est dans le jeton renouvelé : le routeur ouvre alors l'accueil.
        final role = await ref.read(authRepositoryProvider).staffRole(refresh: true);
        if (mounted) ref.invalidate(staffRoleProvider);
        if (role != null) return;
      } catch (_) {
        // Jeton non renouvelé (réseau) : se reconnecter suffit.
      }
    }
    if (mounted) setState(() => _access = access);
  }

  void _retry() {
    setState(() => _access = null);
    _check();
  }

  Future<void> _sendLink() async {
    try {
      await ref.read(authRepositoryProvider).sendEmailVerification();
      if (mounted) setState(() => _linkSent = true);
    } catch (e) {
      if (mounted) showAdminError(context, authErrorMessage(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final access = _access;
    if (access == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final email = ref.watch(authStateProvider).value?.email ?? '';
    if (access == StaffAccess.granted) {
      return Scaffold(
        body: EmptyState(
          icon: Icons.verified_user_outlined,
          title: 'Votre accès est prêt',
          body: "Déconnectez-vous, puis reconnectez-vous avec $email pour ouvrir l'administration.",
          action: _signOutButton(l10n),
        ),
      );
    }
    final unverified = access == StaffAccess.unverified;
    return Scaffold(
      body: EmptyState(
        icon: unverified ? Icons.mark_email_unread_outlined : Icons.lock_outline,
        title: unverified ? 'Confirmez votre adresse e-mail' : l10n.adminForbidden,
        body: unverified
            ? _linkSent
                  ? 'Un lien a été envoyé à $email. Ouvrez-le, puis revenez ici et touchez « Vérifier à nouveau ». '
                        "Pensez à regarder dans les courriers indésirables."
                  : "L'administration n'est ouverte qu'aux adresses confirmées. Vous êtes connecté avec $email."
            : "Vous êtes connecté avec $email. Cette adresse n'a pas de rôle : "
                  "demandez à un administrateur de vous en donner un depuis « Équipe et rôles ».",
        action: Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: [
            if (unverified && !_linkSent)
              FilledButton.icon(
                style: FilledButton.styleFrom(minimumSize: const Size(0, 48)),
                onPressed: _sendLink,
                icon: const Icon(Icons.mail_outline),
                label: const Text('Recevoir le lien de confirmation'),
              )
            else
              FilledButton.icon(
                style: FilledButton.styleFrom(minimumSize: const Size(0, 48)),
                onPressed: _retry,
                icon: const Icon(Icons.refresh),
                label: const Text('Vérifier à nouveau'),
              ),
            _signOutButton(l10n),
          ],
        ),
      ),
    );
  }

  Widget _signOutButton(AppLocalizations l10n) => OutlinedButton.icon(
    onPressed: () => ref.read(authRepositoryProvider).signOut(),
    icon: const Icon(Icons.logout),
    label: Text(l10n.signOut),
  );
}
