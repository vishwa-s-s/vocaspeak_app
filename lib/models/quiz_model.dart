enum QuizQuestionType { meaning, synonym, antonym, sentenceCompletion }

class QuizQuestion {
  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;
  final QuizQuestionType type;
  final String word;

  const QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.type,
    required this.word,
  });
}

class QuizResult {
  final String userId;
  final int dayNumber;
  final int score;
  final int correctAnswers;
  final int incorrectAnswers;
  final DateTime completedAt;

  const QuizResult({
    required this.userId,
    required this.dayNumber,
    required this.score,
    required this.correctAnswers,
    required this.incorrectAnswers,
    required this.completedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'dayNumber': dayNumber,
      'score': score,
      'correctAnswers': correctAnswers,
      'incorrectAnswers': incorrectAnswers,
      'completedAt': completedAt.toIso8601String(),
    };
  }

  factory QuizResult.fromMap(Map<String, dynamic> map) {
    return QuizResult(
      userId: map['userId'] as String? ?? 'guest',
      dayNumber: (map['dayNumber'] as num?)?.toInt() ?? 1,
      score: (map['score'] as num?)?.toInt() ?? 0,
      correctAnswers: (map['correctAnswers'] as num?)?.toInt() ?? 0,
      incorrectAnswers: (map['incorrectAnswers'] as num?)?.toInt() ?? 0,
      completedAt: DateTime.tryParse(map['completedAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}
