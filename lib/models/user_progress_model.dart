class UserProgress {
  final String userId;
  final List<String> learnedWordIds;
  final List<int> completedDays;
  final Map<int, int> quizScores;
  final List<String> badges;
  final DateTime? lastActiveDate;
  final int currentStreak;

  const UserProgress({
    required this.userId,
    this.learnedWordIds = const [],
    this.completedDays = const [],
    this.quizScores = const {},
    this.badges = const [],
    this.lastActiveDate,
    this.currentStreak = 0,
  });

  int get highestQuizScore {
    if (quizScores.isEmpty) return 0;
    return quizScores.values.reduce((a, b) => a > b ? a : b);
  }

  double get challengeCompletionPercent {
    return (completedDays.length / 30.0).clamp(0.0, 1.0);
  }

  UserProgress copyWith({
    String? userId,
    List<String>? learnedWordIds,
    List<int>? completedDays,
    Map<int, int>? quizScores,
    List<String>? badges,
    DateTime? lastActiveDate,
    int? currentStreak,
  }) {
    return UserProgress(
      userId: userId ?? this.userId,
      learnedWordIds: learnedWordIds ?? this.learnedWordIds,
      completedDays: completedDays ?? this.completedDays,
      quizScores: quizScores ?? this.quizScores,
      badges: badges ?? this.badges,
      lastActiveDate: lastActiveDate ?? this.lastActiveDate,
      currentStreak: currentStreak ?? this.currentStreak,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'learnedWordIds': learnedWordIds,
      'completedDays': completedDays,
      'quizScores': quizScores.map((k, v) => MapEntry(k.toString(), v)),
      'badges': badges,
      'lastActiveDate': lastActiveDate?.toIso8601String(),
      'currentStreak': currentStreak,
    };
  }

  factory UserProgress.fromMap(Map<String, dynamic> map) {
    final rawScores = map['quizScores'] as Map<String, dynamic>? ?? {};
    final parsedScores = <int, int>{};
    rawScores.forEach((key, value) {
      final k = int.tryParse(key);
      if (k != null && value is num) {
        parsedScores[k] = value.toInt();
      }
    });

    return UserProgress(
      userId: map['userId'] as String? ?? 'guest',
      learnedWordIds: List<String>.from(map['learnedWordIds'] ?? const []),
      completedDays: List<int>.from(map['completedDays'] ?? const []),
      quizScores: parsedScores,
      badges: List<String>.from(map['badges'] ?? const []),
      lastActiveDate: map['lastActiveDate'] != null
          ? DateTime.tryParse(map['lastActiveDate'] as String)
          : null,
      currentStreak: (map['currentStreak'] as num?)?.toInt() ?? 0,
    );
  }
}
