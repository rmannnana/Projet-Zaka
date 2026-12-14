import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/listing_widgets.dart';
import '../../account/domain/user_profile.dart';
import '../data/admin_repository.dart';
import 'admin_shell.dart';

const _roleLabels = {'admin': 'Administrateur', 'moderator': 'Modérateur', 'none': 'Aucun rôle'};

const _roleHelp = {
  'admin':
      'Accès complet : approuve les biens, gère la facturation et les catalogues, donne et retire les rôles, '
      'y compris ceux des autres administrateurs.',
  'moderator':
      'Vérifie les comptes pros, rend compte des visites sur place, traite les signalements et les suppressions. '
      "Ne peut ni approuver un bien, ni modifier les tarifs, ni donner un rôle.",
};

/// Équipe ZAKA : attribution d'un rôle par adresse e-mail, équipe actuelle et
/// rôles en attente d'une première connexion (admins uniquement).
class TeamScreen extends ConsumerWidget {
  const TeamScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final staff = ref.watch(staffProvider);
    final invites = ref.watch(staffInvitesProvider).value ?? const <AdminRecord>[];
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const GrantRoleCard(),
        SectionCard(
          title: 'Équipe actuelle',
          children: staff.when(
            loading: () => const [LinearProgressIndicator()],
            error: (e, _) => [Text('Chargement impossible : $e')],
            data: (users) => [for (final u in users) _UserRoleTile(key: ValueKey(u.id), user: u)],
          ),
        ),
        if (invites.isNotEmpty)
          SectionCard(
            title: 'En attente de première connexion',
            subtitle: "Ces personnes auront leur rôle en se connectant à l'administration avec l'adresse indiquée.",
            children: [for (final i in invites) _InviteTile(key: ValueKey(i.id), invite: i)],
          ),
      ],
    );
  }
}

/// Saisie de l'adresse e-mail et choix du rôle.
class GrantRoleCard extends ConsumerStatefulWidget {
  const GrantRoleCard({super.key});

  @override
  ConsumerState<GrantRoleCard> createState() => _GrantRoleCardState();
}

class _GrantRoleCardState extends ConsumerState<GrantRoleCard> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  String _role = 'moderator';
  bool _busy = false;

  /// Dernière attribution réussie : adresse, rôle et effet.
  (String, String, RoleGrant)? _done;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy || !_formKey.currentState!.validate()) return;
    final email = _email.text.trim().toLowerCase();
    if (_role == 'admin' && !await _confirmAdmin(context, email)) return;
    if (!mounted) return;
    setState(() {
      _busy = true;
      _done = null;
    });
    try {
      final grant = await ref.read(adminRepositoryProvider).grantRole(email, _role);
      if (!mounted) return;
      setState(() {
        _done = (email, _role, grant);
        // Ne pas laisser « Administrateur » coché pour la personne suivante.
        _role = 'moderator';
      });
      _email.clear();
    } catch (e) {
      if (mounted) showAdminError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      title: 'Donner un rôle',
      subtitle: "Saisissez l'adresse e-mail de la personne, même si elle n'a pas encore de compte ZAKA.",
      children: [
        Form(
          key: _formKey,
          child: TextFormField(
            controller: _email,
            enabled: !_busy,
            keyboardType: TextInputType.emailAddress,
            autocorrect: false,
            decoration: const InputDecoration(labelText: 'Adresse e-mail', prefixIcon: Icon(Icons.mail_outline)),
            validator: (v) =>
                RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch((v ?? '').trim()) ? null : 'Adresse e-mail invalide.',
            onFieldSubmitted: (_) => _submit(),
          ),
        ),
        const SizedBox(height: 8),
        RadioGroup<String>(
          groupValue: _role,
          onChanged: (v) => setState(() => _role = v!),
          child: Column(
            children: [
              for (final role in _roleHelp.keys)
                RadioListTile<String>(
                  value: role,
                  enabled: !_busy,
                  contentPadding: EdgeInsets.zero,
                  title: Text(_roleLabels[role]!, style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text(_roleHelp[role]!),
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Align(
          alignment: Alignment.centerLeft,
          child: FilledButton.icon(
            onPressed: _busy ? null : _submit,
            icon: _busy
                ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.person_add_alt),
            label: const Text('Accorder le rôle'),
          ),
        ),
        if (_done case (final email, final role, final grant)) ...[
          const SizedBox(height: 14),
          _GrantResult(email: email, role: role, grant: grant),
        ],
      ],
    );
  }
}

class _GrantResult extends StatelessWidget {
  const _GrantResult({required this.email, required this.role, required this.grant});

  final String email;
  final String role;
  final RoleGrant grant;

  @override
  Widget build(BuildContext context) {
    final label = _roleLabels[role]!.toLowerCase();
    // Adresse de l'administration telle qu'ouverte dans ce navigateur.
    final base = Uri.base;
    final address = base.scheme.startsWith('http') ? base.origin : '$base';
    return grant == RoleGrant.granted
        ? NoticeCard(
            tone: Tone.sage,
            icon: Icons.check_circle_outline,
            title: 'Rôle accordé',
            text: "$email est maintenant $label. L'administration s'ouvre avec cette adresse sur $address.",
            action: _copyButton(context, address),
          )
        : NoticeCard(
            tone: Tone.peach,
            icon: Icons.schedule,
            title: 'Rôle en attente',
            text:
                "$email n'a pas encore de compte ZAKA, ou n'a pas confirmé son adresse. Envoyez-lui le lien $address : "
                "cette personne sera $label dès qu'elle s'y connectera avec cette adresse, de préférence avec Google.",
            action: _copyButton(context, address),
          );
  }

  Widget _copyButton(BuildContext context, String address) => OutlinedButton.icon(
    style: OutlinedButton.styleFrom(minimumSize: const Size(0, 40)),
    onPressed: () async {
      await Clipboard.setData(ClipboardData(text: address));
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Lien copié.')));
      }
    },
    icon: const Icon(Icons.copy, size: 18),
    label: const Text('Copier le lien'),
  );
}

Future<bool> _confirm(
  BuildContext context, {
  required String title,
  required String text,
  required String action,
}) async =>
    await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: SizedBox(width: 420, child: Text(text)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Annuler')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: Text(action)),
        ],
      ),
    ) ??
    false;

Future<bool> _confirmAdmin(BuildContext context, String who) => _confirm(
  context,
  title: 'Donner tous les droits ?',
  text: "$who pourra tout faire dans l'administration, y compris retirer les autres administrateurs.",
  action: 'Nommer administrateur',
);

class _UserRoleTile extends ConsumerStatefulWidget {
  const _UserRoleTile({super.key, required this.user});

  final UserProfile user;

  @override
  ConsumerState<_UserRoleTile> createState() => _UserRoleTileState();
}

class _UserRoleTileState extends ConsumerState<_UserRoleTile> {
  bool _busy = false;

  Future<void> _change(String role) async {
    final u = widget.user;
    if (role == u.staffRole) return;
    final who = u.email ?? u.displayName;
    var ok = true;
    if (role == 'admin') {
      ok = await _confirmAdmin(context, who);
    } else if (role == 'none') {
      ok = await _confirm(
        context,
        title: "Retirer de l'équipe ?",
        text: "$who n'aura plus accès à l'administration. Son compte ZAKA est conservé.",
        action: 'Retirer',
      );
    }
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref.read(adminRepositoryProvider).setRole(u.id, role);
      messenger.showSnackBar(
        const SnackBar(
          content: Text("Rôle modifié. Si la personne est connectée, le changement prend jusqu'à une heure."),
        ),
      );
    } catch (e) {
      if (mounted) showAdminError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final u = widget.user;
    final isMe = u.id == ref.watch(staffUidProvider);
    final name = u.displayName.isEmpty ? (u.email ?? u.id) : u.displayName;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: InitialsAvatar(name),
      title: Text(isMe ? '$name (vous)' : name, style: const TextStyle(fontWeight: FontWeight.w700)),
      subtitle: u.displayName.isEmpty ? null : Text(u.email ?? ''),
      trailing: _busy
          ? const SizedBox.square(dimension: 24, child: CircularProgressIndicator(strokeWidth: 2))
          : DropdownButton<String>(
              value: _roleLabels.containsKey(u.staffRole) ? u.staffRole : 'none',
              onChanged: isMe ? null : (v) => _change(v!),
              items: [
                for (final e in _roleLabels.entries) DropdownMenuItem(value: e.key, child: Text(e.value)),
              ],
            ),
    );
  }
}

class _InviteTile extends ConsumerStatefulWidget {
  const _InviteTile({super.key, required this.invite});

  final AdminRecord invite;

  @override
  ConsumerState<_InviteTile> createState() => _InviteTileState();
}

class _InviteTileState extends ConsumerState<_InviteTile> {
  bool _busy = false;

  Future<void> _cancel(String email) async {
    setState(() => _busy = true);
    try {
      await ref.read(adminRepositoryProvider).cancelInvite(email);
    } catch (e) {
      if (mounted) showAdminError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final email = widget.invite.str('email') ?? '';
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const ToneIcon(Icons.schedule, tone: Tone.peach),
      title: Text(email, style: const TextStyle(fontWeight: FontWeight.w700)),
      subtitle: Text(_roleLabels[widget.invite.str('role')] ?? ''),
      trailing: TextButton(onPressed: _busy ? null : () => _cancel(email), child: const Text('Annuler')),
    );
  }
}
