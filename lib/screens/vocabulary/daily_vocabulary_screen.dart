import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';
import '../../data/vocabulary_data.dart';
import '../../models/vocabulary_model.dart';
import '../../providers/app_providers.dart';

class DailyVocabularyScreen extends ConsumerStatefulWidget {
  final int dayNumber;
  const DailyVocabularyScreen({super.key, required this.dayNumber});

  @override
  ConsumerState<DailyVocabularyScreen> createState() =>
      _DailyVocabularyScreenState();
}

class _DailyVocabularyScreenState
    extends ConsumerState<DailyVocabularyScreen> {
  int _currentIndex = 0;
  bool _showBack = false;

  @override
  Widget build(BuildContext context) {
    final words = VocabularyData.wordsForDay(widget.dayNumber);
    final progress = ref.watch(userProgressProvider);
    final currentWord = words[_currentIndex];
    final isLearned = progress.learnedWordIds.contains(currentWord.id);

    return Scaffold(
      appBar: AppBar(
        title: Text('Day ${widget.dayNumber} • Word ${_currentIndex + 1}/${words.length}'),
        actions: [
          TextButton(
            onPressed: () => context.go('/quiz?day=${widget.dayNumber}'),
            child: const Text('Take Quiz'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            LinearProgressIndicator(
              value: (_currentIndex + 1) / words.length,
              borderRadius: BorderRadius.circular(8),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GestureDetector(
                onTap: () => setState(() => _showBack = !_showBack),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: _showBack ? pi : 0),
                  duration: const Duration(milliseconds: 400),
                  builder: (context, angle, child) {
                    final isFront = angle < pi / 2;
                    return Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.001)
                        ..rotateY(angle),
                      child: isFront
                          ? _FlashcardFront(
                              word: currentWord,
                              onSpeak: () => ref
                                  .read(ttsServiceProvider)
                                  .speak(currentWord.word),
                            )
                          : Transform(
                              alignment: Alignment.center,
                              transform: Matrix4.identity()..rotateY(pi),
                              child: _FlashcardBack(word: currentWord),
                            ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Tap card to flip',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      isLearned ? AppTheme.successGreen : AppTheme.primaryIndigo,
                ),
                onPressed: () => ref
                    .read(userProgressProvider.notifier)
                    .markWordLearned(currentWord.id),
                icon: Icon(
                    isLearned ? Icons.check_circle : Icons.check_circle_outline),
                label: Text(isLearned ? 'Marked as Learned' : 'Mark as Learned'),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _currentIndex > 0
                        ? () => setState(() {
                              _currentIndex--;
                              _showBack = false;
                            })
                        : null,
                    child: const Text('Previous'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _currentIndex < words.length - 1
                        ? () => setState(() {
                              _currentIndex++;
                              _showBack = false;
                            })
                        : () => context.go('/quiz?day=${widget.dayNumber}'),
                    child: Text(_currentIndex < words.length - 1
                        ? 'Next Word'
                        : 'Start Daily Quiz'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FlashcardFront extends StatelessWidget {
  final VocabularyWord word;
  final VoidCallback onSpeak;

  const _FlashcardFront({required this.word, required this.onSpeak});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: AppTheme.primaryGradient,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Chip(
            label: Text(word.partOfSpeech),
            backgroundColor: Colors.white24,
            labelStyle: const TextStyle(color: Colors.white),
          ),
          const SizedBox(height: 20),
          Text(
            word.word,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 24),
          IconButton.filled(
            style: IconButton.styleFrom(
              backgroundColor: Colors.white24,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.all(16),
            ),
            iconSize: 32,
            onPressed: onSpeak,
            icon: const Icon(Icons.volume_up_rounded),
          ),
        ],
      ),
    );
  }
}

class _FlashcardBack extends StatelessWidget {
  final VocabularyWord word;

  const _FlashcardBack({required this.word});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                word.word,
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const Divider(height: 24),
              const Text('Meaning',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              Text(word.meaning),
              const SizedBox(height: 12),
              Text('Tamil: ${word.tamilMeaning}'),
              Text('Hindi: ${word.hindiMeaning}'),
              const SizedBox(height: 12),
              Text('Synonyms: ${word.synonyms.join(', ')}'),
              Text('Antonyms: ${word.antonyms.join(', ')}'),
              const SizedBox(height: 12),
              const Text('Example',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              Text(
                '"${word.exampleSentence}"',
                style: const TextStyle(fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
