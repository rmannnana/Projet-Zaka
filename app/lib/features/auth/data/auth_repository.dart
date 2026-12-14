import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/bootstrap.dart';

/// Accès à Firebase Auth : e-mail avec mot de passe, ou Google.
class AuthRepository {
  AuthRepository(this._auth);

  final FirebaseAuth _auth;

  Stream<User?> authStateChanges() => _auth.idTokenChanges();

  User? get currentUser => _auth.currentUser;

  Future<void> signInWithEmail(String email, String password) =>
      _auth.signInWithEmailAndPassword(email: email.trim(), password: password);

  Future<void> signUpWithEmail({
    required String email,
    required String password,
    required String displayName,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    await cred.user?.updateDisplayName(displayName.trim());
  }

  /// Envoie le lien de réinitialisation du mot de passe à [email].
  Future<void> sendPasswordReset(String email) => _auth.sendPasswordResetEmail(email: email.trim());

  /// Envoie à la personne connectée un lien pour confirmer son adresse.
  Future<void> sendEmailVerification() async => _auth.currentUser?.sendEmailVerification();

  Future<void> signInWithGoogle() async {
    final provider = GoogleAuthProvider()..setCustomParameters({'prompt': 'select_account'});
    if (kIsWeb) {
      await _auth.signInWithPopup(provider);
    } else {
      await _auth.signInWithProvider(provider);
    }
  }

  Future<void> signOut() => _auth.signOut();

  /// Rôle staff (`admin` ou `moderator`) porté par les custom claims.
  Future<String?> staffRole({bool refresh = false}) async {
    final token = await _auth.currentUser?.getIdTokenResult(refresh);
    return token?.claims?['role'] as String?;
  }
}

final firebaseAuthProvider = Provider<FirebaseAuth>((ref) => FirebaseAuth.instance);

final functionsProvider = Provider<FirebaseFunctions>(
  (ref) => FirebaseFunctions.instanceFor(region: functionsRegion),
);

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(ref.watch(firebaseAuthProvider)),
);

/// Utilisateur connecté (null si déconnecté).
final authStateProvider = StreamProvider<User?>(
  (ref) => ref.watch(authRepositoryProvider).authStateChanges(),
);

/// Rôle staff de l'utilisateur connecté, relu à chaque changement de jeton.
final staffRoleProvider = FutureProvider<String?>((ref) async {
  final user = await ref.watch(authStateProvider.future);
  if (user == null) return null;
  return ref.read(authRepositoryProvider).staffRole();
});

/// Message en français pour une erreur Firebase Auth.
String authErrorMessage(Object error) {
  final code = error is FirebaseAuthException ? error.code : null;
  return switch (code) {
    'invalid-credential' || 'wrong-password' || 'user-not-found' => 'E-mail ou mot de passe incorrect.',
    'email-already-in-use' => 'Un compte existe déjà avec cette adresse.',
    'weak-password' => 'Mot de passe trop faible.',
    'invalid-email' => 'Adresse e-mail invalide.',
    'popup-closed-by-user' || 'web-context-canceled' || 'canceled' => 'Connexion annulée.',
    'account-exists-with-different-credential' =>
      'Un compte existe déjà avec cet e-mail. Connectez-vous avec votre mot de passe.',
    'network-request-failed' => 'Pas de connexion internet.',
    'too-many-requests' => 'Trop de tentatives. Réessayez dans quelques minutes.',
    _ => 'Une erreur est survenue. Réessayez.',
  };
}
