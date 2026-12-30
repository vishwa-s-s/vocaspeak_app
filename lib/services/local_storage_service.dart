import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants/app_constants.dart';
import '../models/user_model.dart';
import '../models/user_progress_model.dart';

class LocalStorageService {
  final SharedPreferences _prefs;

  LocalStorageService(this._prefs);

  bool get isOnboardingComplete =>
      _prefs.getBool(AppConstants.keyOnboardingComplete) ?? false;

  Future<void> setOnboardingComplete(bool value) async {
    await _prefs.setBool(AppConstants.keyOnboardingComplete, value);
  }

  String get learningLevel =>
      _prefs.getString(AppConstants.keyLearningLevel) ?? 'Beginner';

  Future<void> setLearningLevel(String level) async {
    await _prefs.setString(AppConstants.keyLearningLevel, level);
  }

  bool get isDarkMode => _prefs.getBool(AppConstants.keyThemeMode) ?? false;

  Future<void> setDarkMode(bool isDark) async {
    await _prefs.setBool(AppConstants.keyThemeMode, isDark);
  }

  String get languagePref =>
      _prefs.getString(AppConstants.keyLanguagePref) ?? 'English + Tamil & Hindi';

  Future<void> setLanguagePref(String lang) async {
    await _prefs.setString(AppConstants.keyLanguagePref, lang);
  }

  bool get notificationsEnabled =>
      _prefs.getBool(AppConstants.keyNotificationsEnabled) ?? true;

  Future<void> setNotificationsEnabled(bool enabled) async {
    await _prefs.setBool(AppConstants.keyNotificationsEnabled, enabled);
  }

  List<String> get favoriteWordIds =>
      _prefs.getStringList(AppConstants.keyFavorites) ?? [];

  Future<void> toggleFavorite(String wordId) async {
    final list = List<String>.from(favoriteWordIds);
    if (list.contains(wordId)) {
      list.remove(wordId);
    } else {
      list.add(wordId);
    }
    await _prefs.setStringList(AppConstants.keyFavorites, list);
  }

  UserModel? getGuestUser() {
    final raw = _prefs.getString(AppConstants.keyGuestUser);
    if (raw == null) return null;
    return UserModel.fromMap(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> saveGuestUser(UserModel user) async {
    await _prefs.setString(AppConstants.keyGuestUser, jsonEncode(user.toMap()));
  }

  Future<void> clearGuestUser() async {
    await _prefs.remove(AppConstants.keyGuestUser);
  }

  UserProgress? getUserProgress(String userId) {
    final raw = _prefs.getString('${AppConstants.keyUserProgress}_$userId');
    if (raw == null) return null;
    return UserProgress.fromMap(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> saveUserProgress(UserProgress progress) async {
    await _prefs.setString(
      '${AppConstants.keyUserProgress}_${progress.userId}',
      jsonEncode(progress.toMap()),
    );
  }
}
