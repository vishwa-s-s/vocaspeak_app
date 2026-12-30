import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import '../models/user_model.dart';
import '../services/local_storage_service.dart';

class AuthRepository {
  final LocalStorageService _localStorage;

  AuthRepository(this._localStorage);

  bool get _firebaseReady => Firebase.apps.isNotEmpty;

  UserModel? getCurrentUser() {
    if (_firebaseReady) {
      final fbUser = FirebaseAuth.instance.currentUser;
      if (fbUser != null) {
        return UserModel(
          uid: fbUser.uid,
          name: fbUser.displayName ?? 'Learner',
          email: fbUser.email ?? '',
          learningLevel: _localStorage.learningLevel,
          createdAt: fbUser.metadata.creationTime ?? DateTime.now(),
          isGuest: false,
        );
      }
    }
    return _localStorage.getGuestUser();
  }

  Future<UserModel> signInWithEmail(String email, String password) async {
    if (_firebaseReady) {
      final cred = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
      final user = cred.user!;
      return UserModel(
        uid: user.uid,
        name: user.displayName ?? email.split('@').first,
        email: user.email ?? email,
        learningLevel: _localStorage.learningLevel,
        createdAt: DateTime.now(),
      );
    }
    // Offline/demo fallback when Firebase is not configured
    final demoUser = UserModel(
      uid: 'local_${email.hashCode}',
      name: email.split('@').first,
      email: email,
      learningLevel: _localStorage.learningLevel,
      createdAt: DateTime.now(),
      isGuest: false,
    );
    await _localStorage.saveGuestUser(demoUser);
    return demoUser;
  }

  Future<UserModel> registerWithEmail(
    String name,
    String email,
    String password,
  ) async {
    if (_firebaseReady) {
      final cred = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      await cred.user?.updateDisplayName(name);
      return UserModel(
        uid: cred.user!.uid,
        name: name,
        email: email,
        learningLevel: _localStorage.learningLevel,
        createdAt: DateTime.now(),
      );
    }
    final demoUser = UserModel(
      uid: 'local_${email.hashCode}',
      name: name,
      email: email,
      learningLevel: _localStorage.learningLevel,
      createdAt: DateTime.now(),
      isGuest: false,
    );
    await _localStorage.saveGuestUser(demoUser);
    return demoUser;
  }

  Future<void> sendPasswordReset(String email) async {
    if (_firebaseReady) {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
    }
  }

  Future<UserModel> signInAsGuest() async {
    final guest = UserModel(
      uid: 'guest_user',
      name: 'Guest Learner',
      email: 'guest@vocaspeak.app',
      learningLevel: _localStorage.learningLevel,
      createdAt: DateTime.now(),
      isGuest: true,
    );
    await _localStorage.saveGuestUser(guest);
    return guest;
  }

  Future<void> signOut() async {
    if (_firebaseReady) {
      await FirebaseAuth.instance.signOut();
    }
    await _localStorage.clearGuestUser();
  }
}
