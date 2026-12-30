import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../data/vocabulary_data.dart';
import '../../providers/app_providers.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateProvider);
    final progress = ref.watch(userProgressProvider);
    final currentDay = (progress.completedDays.length + 1).clamp(1, 30);
    final todaysWords = VocabularyData.wordsForDay(currentDay);
    final quote = AppConstants.motivationalQuotes[
        DateTime.now().day % AppConstants.motivationalQuotes.length];

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, ${user?.name ?? 'Learner'} 👋',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            Text(
              'Day $currentDay of 30 • ${user?.learningLevel ?? 'Beginner'}',
              style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.emoji_events_outlined),
            tooltip: '30-Day Challenge',
            onPressed: () => context.push('/challenge'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Stats Row
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  icon: Icons.local_fire_department_rounded,
                  color: AppTheme.accentAmber,
                  label: 'Streak',
                  value: '${progress.currentStreak} Days',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                  icon: Icons.check_circle_rounded,
                  color: AppTheme.successGreen,
                  label: 'Words Learned',
                  value: '${progress.learnedWordIds.length}',
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // 30-Day Challenge Progress Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      '30-Day Challenge',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${(progress.challengeCompletionPercent * 100).toInt()}%',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress.challengeCompletionPercent,
                    minHeight: 8,
                    backgroundColor: Colors.white24,
                    valueColor: const AlwaysStoppedAnimation(Colors.white),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: AppTheme.primaryIndigo,
                        ),
                        onPressed: () =>
                            context.push('/daily-vocabulary?day=$currentDay'),
                        child: Text('Learn Day $currentDay Words'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    IconButton.filled(
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white24,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () => context.push('/challenge'),
                      icon: const Icon(Icons.calendar_month_rounded),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Quick Shortcuts
          Row(
            children: [
              Expanded(
                child: _ShortcutCard(
                  icon: Icons.quiz_rounded,
                  title: 'Daily Quiz',
                  subtitle: '10 Questions',
                  color: AppTheme.primaryPurple,
                  onTap: () => context.go('/quiz?day=$currentDay'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ShortcutCard(
                  icon: Icons.record_voice_over_rounded,
                  title: 'Pronunciation',
                  subtitle: 'Speak & Match',
                  color: AppTheme.secondaryTeal,
                  onTap: () => context.go('/practice'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _ShortcutCard(
            icon: Icons.smart_toy_rounded,
            title: 'AI Speaking Practice',
            subtitle: 'Job interviews, meetings & 1-minute topics',
            color: AppTheme.primaryIndigo,
            onTap: () => context.push('/ai-speaking'),
          ),
          const SizedBox(height: 20),

          // Today's 10 Words Preview
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Today's 10 Words (Day $currentDay)",
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () =>
                    context.push('/daily-vocabulary?day=$currentDay'),
                child: const Text('Start Flashcards'),
              ),
            ],
          ),
          ...todaysWords.take(4).map(
                (w) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    title: Text(
                      w.word,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(w.meaning, maxLines: 1, overflow: TextOverflow.ellipsis),
                    trailing: IconButton(
                      icon: const Icon(Icons.volume_up_rounded),
                      onPressed: () => ref.read(ttsServiceProvider).speak(w.word),
                    ),
                  ),
                ),
              ),
          const SizedBox(height: 12),

          // Motivational Quote
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(Icons.format_quote_rounded,
                      color: AppTheme.primaryIndigo, size: 32),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      quote,
                      style: const TextStyle(
                        fontStyle: FontStyle.italic,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final String value;

  const _StatCard({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                Text(value,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ShortcutCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _ShortcutCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    Text(subtitle,
                        style: TextStyle(
                            fontSize: 12, color: Colors.grey.shade600)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
