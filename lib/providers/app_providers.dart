import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/quiz_model.dart';
import '../models/user_model.dart';
import '../models/user_progress_model.dart';
import '../repositories/auth_repository.dart';
import '../repositories/progress_repository.dart';
import '../services/ai_speaking_service.dart';
import '../services/local_storage_service.dart';
import '../services/notification_service.dart';
import '../services/speech_service.dart';
import '../services/tts_service.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('SharedPreferences must be overridden in main.dart');
});

final localStorageProvider = Provider<LocalStorageService>((ref) {
  return LocalStorageService(ref.watch(sharedPreferencesProvider));
});

final ttsServiceProvider = Provider<TtsService>((ref) => TtsService());
final speechServiceProvider = Provider<SpeechService>((ref) => SpeechService());
final aiSpeakingServiceProvider =
    Provider<AiSpeakingService>((ref) => AiSpeakingService());
final notificationServiceProvider =
    Provider<NotificationService>((ref) => NotificationService());

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(ref.watch(localStorageProvider));
});

final progressRepositoryProvider = Provider<ProgressRepository>((ref) {
  return ProgressRepository(ref.watch(localStorageProvider));
});

final themeModeProvider = StateNotifierProvider<ThemeModeNotifier, ThemeMode>(
  (ref) => ThemeModeNotifier(ref.watch(localStorageProvider)),
);

class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  final LocalStorageService _storage;
  ThemeModeNotifier(this._storage)
      : super(_storage.isDarkMode ? ThemeMode.dark : ThemeMode.light);

  Future<void> toggle() async {
    final next = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    state = next;
    await _storage.setDarkMode(next == ThemeMode.dark);
  }
}

final authStateProvider =
    StateNotifierProvider<AuthNotifier, UserModel?>((ref) {
  return AuthNotifier(ref.watch(authRepositoryProvider));
});

class AuthNotifier extends StateNotifier<UserModel?> {
  final AuthRepository _repo;
  AuthNotifier(this._repo) : super(_repo.getCurrentUser());

  Future<void> signIn(String email, String password) async {
    state = await _repo.signInWithEmail(email, password);
  }

  Future<void> register(String name, String email, String password) async {
    state = await _repo.registerWithEmail(name, email, password);
  }

  Future<void> signInAsGuest() async {
    state = await _repo.signInAsGuest();
  }

  Future<void> signOut() async {
    await _repo.signOut();
    state = null;
  }
}

final favoritesProvider =
    StateNotifierProvider<FavoritesNotifier, List<String>>((ref) {
  return FavoritesNotifier(ref.watch(localStorageProvider));
});

class FavoritesNotifier extends StateNotifier<List<String>> {
  final LocalStorageService _storage;
  FavoritesNotifier(this._storage) : super(_storage.favoriteWordIds);

  Future<void> toggle(String wordId) async {
    await _storage.toggleFavorite(wordId);
    state = _storage.favoriteWordIds;
  }
}

final userProgressProvider =
    StateNotifierProvider<UserProgressNotifier, UserProgress>((ref) {
  final user = ref.watch(authStateProvider);
  final repo = ref.watch(progressRepositoryProvider);
  return UserProgressNotifier(repo, user?.uid ?? 'guest_user');
});

class UserProgressNotifier extends StateNotifier<UserProgress> {
  final ProgressRepository _repo;
  final String _userId;

  UserProgressNotifier(this._repo, this._userId)
      : super(UserProgress(userId: _userId, currentStreak: 1)) {
    _load();
  }

  Future<void> _load() async {
    state = await _repo.loadProgress(_userId);
  }

  Future<void> markWordLearned(String wordId) async {
    if (state.learnedWordIds.contains(wordId)) return;
    final updatedIds = [...state.learnedWordIds, wordId];
    final badges = List<String>.from(state.badges);
    if (updatedIds.length >= 10 && !badges.contains('First 10 Words')) {
      badges.add('First 10 Words');
    }
    if (updatedIds.length >= 50 && !badges.contains('50 Words Club')) {
      badges.add('50 Words Club');
    }
    state = state.copyWith(
      learnedWordIds: updatedIds,
      badges: badges,
      lastActiveDate: DateTime.now(),
    );
    await _repo.saveProgress(state);
  }

  Future<void> recordQuizResult(QuizResult result) async {
    final scores = Map<int, int>.from(state.quizScores);
    final prev = scores[result.dayNumber] ?? 0;
    if (result.score > prev) {
      scores[result.dayNumber] = result.score;
    }
    final completed = List<int>.from(state.completedDays);
    if (!completed.contains(result.dayNumber)) {
      completed.add(result.dayNumber);
    }
    final badges = List<String>.from(state.badges);
    if (result.score == 10 && !badges.contains('Perfect Quiz')) {
      badges.add('Perfect Quiz');
    }
    if (completed.length >= 7 && !badges.contains('7-Day Streak')) {
      badges.add('7-Day Streak');
    }
    if (completed.length >= 30 && !badges.contains('30-Day Champion')) {
      badges.add('30-Day Champion');
    }

    state = state.copyWith(
      quizScores: scores,
      completedDays: completed,
      badges: badges,
      currentStreak: completed.length,
      lastActiveDate: DateTime.now(),
    );
    await _repo.saveProgress(state);
    await _repo.saveQuizResult(result);
  }
}
