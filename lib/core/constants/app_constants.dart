class AppConstants {
  static const String appName = 'VocaSpeak';
  static const String tagline = 'Learn Words. Speak Confidently.';
  static const int totalChallengeDays = 30;
  static const int wordsPerDay = 10;
  static const int quizQuestionsCount = 10;

  // SharedPreferences keys
  static const String keyOnboardingComplete = 'onboarding_complete';
  static const String keyLearningLevel = 'learning_level';
  static const String keyThemeMode = 'theme_mode';
  static const String keyLanguagePref = 'language_pref';
  static const String keyNotificationsEnabled = 'notifications_enabled';
  static const String keyGuestUser = 'guest_user';
  static const String keyUserProgress = 'user_progress';
  static const String keyFavorites = 'favorite_words';
  static const String keyQuizHistory = 'quiz_history';

  static const List<String> learningLevels = [
    'Beginner',
    'Intermediate',
    'Advanced',
  ];

  static const List<String> motivationalQuotes = [
    'The limits of my language mean the limits of my world. — Ludwig Wittgenstein',
    'One language sets you in a corridor for life. Two languages open every door along the way.',
    'Speak clearly, if you speak at all; carve every word before you let it fall.',
    'Confidence comes from preparation and daily practice.',
    'Every expert was once a beginner who refused to quit.',
    'Words are, of course, the most powerful drug used by mankind. — Rudyard Kipling',
  ];
}
