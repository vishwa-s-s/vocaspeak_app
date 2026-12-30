import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../models/quiz_model.dart';
import '../models/user_progress_model.dart';
import '../services/local_storage_service.dart';

class ProgressRepository {
  final LocalStorageService _localStorage;

  ProgressRepository(this._localStorage);

  bool get _firebaseReady => Firebase.apps.isNotEmpty;

  Future<UserProgress> loadProgress(String userId) async {
    final local = _localStorage.getUserProgress(userId);
    if (_firebaseReady && userId != 'guest_user') {
      try {
        final doc = await FirebaseFirestore.instance
            .collection('user_progress')
            .doc(userId)
            .get();
        if (doc.exists && doc.data() != null) {
          final remote = UserProgress.fromMap(doc.data()!);
          await _localStorage.saveUserProgress(remote);
          return remote;
        }
      } catch (_) {
        // Fallback to local progress
      }
    }
    return local ?? UserProgress(userId: userId, currentStreak: 1);
  }

  Future<void> saveProgress(UserProgress progress) async {
    await _localStorage.saveUserProgress(progress);
    if (_firebaseReady && progress.userId != 'guest_user') {
      try {
        await FirebaseFirestore.instance
            .collection('user_progress')
            .doc(progress.userId)
            .set(progress.toMap(), SetOptions(merge: true));
      } catch (_) {
        // Offline-safe
      }
    }
  }

  Future<void> saveQuizResult(QuizResult result) async {
    if (_firebaseReady && result.userId != 'guest_user') {
      try {
        await FirebaseFirestore.instance
            .collection('quiz_results')
            .add(result.toMap());
      } catch (_) {
        // Offline-safe
      }
    }
  }
}
