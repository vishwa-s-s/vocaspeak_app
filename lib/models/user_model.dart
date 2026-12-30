class UserModel {
  final String uid;
  final String name;
  final String email;
  final String learningLevel;
  final int currentStreak;
  final int totalWordsLearned;
  final int highestQuizScore;
  final List<int> completedDays;
  final DateTime createdAt;
  final bool isGuest;

  const UserModel({
    required this.uid,
    required this.name,
    required this.email,
    this.learningLevel = 'Beginner',
    this.currentStreak = 0,
    this.totalWordsLearned = 0,
    this.highestQuizScore = 0,
    this.completedDays = const [],
    required this.createdAt,
    this.isGuest = false,
  });

  UserModel copyWith({
    String? uid,
    String? name,
    String? email,
    String? learningLevel,
    int? currentStreak,
    int? totalWordsLearned,
    int? highestQuizScore,
    List<int>? completedDays,
    DateTime? createdAt,
    bool? isGuest,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      name: name ?? this.name,
      email: email ?? this.email,
      learningLevel: learningLevel ?? this.learningLevel,
      currentStreak: currentStreak ?? this.currentStreak,
      totalWordsLearned: totalWordsLearned ?? this.totalWordsLearned,
      highestQuizScore: highestQuizScore ?? this.highestQuizScore,
      completedDays: completedDays ?? this.completedDays,
      createdAt: createdAt ?? this.createdAt,
      isGuest: isGuest ?? this.isGuest,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'learningLevel': learningLevel,
      'currentStreak': currentStreak,
      'totalWordsLearned': totalWordsLearned,
      'highestQuizScore': highestQuizScore,
      'completedDays': completedDays,
      'createdAt': createdAt.toIso8601String(),
      'isGuest': isGuest,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] as String? ?? 'guest',
      name: map['name'] as String? ?? 'Learner',
      email: map['email'] as String? ?? '',
      learningLevel: map['learningLevel'] as String? ?? 'Beginner',
      currentStreak: (map['currentStreak'] as num?)?.toInt() ?? 0,
      totalWordsLearned: (map['totalWordsLearned'] as num?)?.toInt() ?? 0,
      highestQuizScore: (map['highestQuizScore'] as num?)?.toInt() ?? 0,
      completedDays: List<int>.from(map['completedDays'] ?? const []),
      createdAt: DateTime.tryParse(map['createdAt'] as String? ?? '') ??
          DateTime.now(),
      isGuest: map['isGuest'] as bool? ?? false,
    );
  }
}
