import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';
import '../../data/vocabulary_data.dart';
import '../../models/quiz_model.dart';
import '../../providers/app_providers.dart';

class QuizScreen extends ConsumerStatefulWidget {
  final int dayNumber;
  const QuizScreen({super.key, this.dayNumber = 1});

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  late List<QuizQuestion> _questions;
  int _current = 0;
  int? _selectedOption;
  bool _answered = false;
  int _correctCount = 0;
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    _buildQuiz();
  }

  void _buildQuiz() {
    final dayWords = VocabularyData.wordsForDay(widget.dayNumber);
    final allWords = VocabularyData.allWords;
    final rand = Random(widget.dayNumber);

    _questions = List.generate(dayWords.length, (i) {
      final target = dayWords[i];
      final distractors = <String>[];
      while (distractors.length < 3) {
        final candidate = allWords[rand.nextInt(allWords.length)];
        if (candidate.id != target.id &&
            !distractors.contains(candidate.meaning)) {
          distractors.add(candidate.meaning);
        }
      }

      final options = [...distractors, target.meaning]..shuffle(rand);
      final correctIdx = options.indexOf(target.meaning);

      return QuizQuestion(
        id: 'q_${widget.dayNumber}_$i',
        question: 'What is the meaning of "${target.word}"?',
        options: options,
        correctIndex: correctIdx,
        type: QuizQuestionType.meaning,
        word: target.word,
      );
    });

    _current = 0;
    _selectedOption = null;
    _answered = false;
    _correctCount = 0;
    _finished = false;
  }

  void _selectOption(int index) {
    if (_answered) return;
    setState(() {
      _selectedOption = index;
      _answered = true;
      if (index == _questions[_current].correctIndex) {
        _correctCount++;
      }
    });
  }

  Future<void> _next() async {
    if (_current < _questions.length - 1) {
      setState(() {
        _current++;
        _selectedOption = null;
        _answered = false;
      });
    } else {
      final user = ref.read(authStateProvider);
      final result = QuizResult(
        userId: user?.uid ?? 'guest_user',
        dayNumber: widget.dayNumber,
        score: _correctCount,
        correctAnswers: _correctCount,
        incorrectAnswers: _questions.length - _correctCount,
        completedAt: DateTime.now(),
      );
      await ref.read(userProgressProvider.notifier).recordQuizResult(result);
      setState(() => _finished = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_finished) {
      return Scaffold(
        appBar: AppBar(title: Text('Day ${widget.dayNumber} Quiz Result')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.emoji_events_rounded,
                        size: 64, color: AppTheme.accentAmber),
                    const SizedBox(height: 16),
                    Text(
                      'Score: $_correctCount / ${_questions.length}',
                      style: const TextStyle(
                          fontSize: 26, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Correct: $_correctCount  •  Incorrect: ${_questions.length - _correctCount}',
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () => setState(_buildQuiz),
                      child: const Text('Retry Quiz'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    final q = _questions[_current];

    return Scaffold(
      appBar: AppBar(
        title: Text('Day ${widget.dayNumber} Quiz (${_current + 1}/${_questions.length})'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LinearProgressIndicator(
              value: (_current + 1) / _questions.length,
              borderRadius: BorderRadius.circular(8),
            ),
            const SizedBox(height: 24),
            Text(
              q.question,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ...List.generate(q.options.length, (i) {
              Color? tileColor;
              if (_answered) {
                if (i == q.correctIndex) {
                  tileColor = AppTheme.successGreen.withValues(alpha: 0.18);
                } else if (i == _selectedOption) {
                  tileColor = AppTheme.errorRed.withValues(alpha: 0.18);
                }
              }
              return Card(
                color: tileColor,
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  title: Text(q.options[i]),
                  onTap: () => _selectOption(i),
                ),
              );
            }),
            const Spacer(),
            if (_answered)
              ElevatedButton(
                onPressed: _next,
                child: Text(_current < _questions.length - 1
                    ? 'Next Question'
                    : 'Finish Quiz'),
              ),
          ],
        ),
      ),
    );
  }
}
