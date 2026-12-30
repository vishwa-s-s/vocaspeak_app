import 'package:flutter_test/flutter_test.dart';
import 'package:vocaspeak/core/utils/validators.dart';
import 'package:vocaspeak/data/vocabulary_data.dart';
import 'package:vocaspeak/services/speech_service.dart';

void main() {
  group('VocabularyData Tests', () {
    test('Contains 300 vocabulary words across 30 days', () {
      expect(VocabularyData.allWords.length, 300);
      for (int day = 1; day <= 30; day++) {
        expect(VocabularyData.wordsForDay(day).length, 10);
      }
    });
  });

  group('Validators Tests', () {
    test('Validates email correctly', () {
      expect(Validators.validateEmail(''), isNotNull);
      expect(Validators.validateEmail('invalid'), isNotNull);
      expect(Validators.validateEmail('student@vocaspeak.app'), isNull);
    });

    test('Validates password length', () {
      expect(Validators.validatePassword('123'), isNotNull);
      expect(Validators.validatePassword('123456'), isNull);
    });
  });

  group('SpeechService Word Matching Tests', () {
    test('Computes accurate word match percentage', () {
      final service = SpeechService();
      final result = service.evaluateMatch(
        expected: 'Articulate your ideas clearly',
        recognized: 'articulate your ideas',
      );
      expect(result.matchedWords.length, 3);
      expect(result.missedWords, ['clearly']);
      expect(result.matchPercentage, 75.0);
    });
  });
}
