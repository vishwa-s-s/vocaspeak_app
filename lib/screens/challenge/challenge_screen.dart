import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import '../../core/theme/app_theme.dart';
import '../../providers/app_providers.dart';

class ChallengeScreen extends ConsumerWidget {
  const ChallengeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(userProgressProvider);
    final user = ref.watch(authStateProvider);
    final unlockedUpTo = (progress.completedDays.length + 1).clamp(1, 30);

    return Scaffold(
      appBar: AppBar(title: const Text('30-Day Learning Challenge')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${progress.completedDays.length} / 30 Days Completed',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: progress.challengeCompletionPercent,
                  backgroundColor: Colors.white24,
                  valueColor: const AlwaysStoppedAnimation(Colors.white),
                ),
                if (progress.completedDays.length >= 30) ...[
                  const SizedBox(height: 14),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppTheme.primaryIndigo,
                    ),
                    onPressed: () {
                      Share.share(
                        'I completed the 30-Day VocaSpeak English Vocabulary Challenge! (${user?.name ?? 'Learner'})',
                      );
                    },
                    icon: const Icon(Icons.workspace_premium_rounded),
                    label: const Text('Share Completion Certificate'),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 20),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.1,
            ),
            itemCount: 30,
            itemBuilder: (context, index) {
              final day = index + 1;
              final isCompleted = progress.completedDays.contains(day);
              final isUnlocked = day <= unlockedUpTo;

              return Card(
                color: isCompleted
                    ? AppTheme.successGreen.withValues(alpha: 0.15)
                    : null,
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: isUnlocked
                      ? () => context.push('/daily-vocabulary?day=$day')
                      : null,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        isCompleted
                            ? Icons.check_circle_rounded
                            : (isUnlocked
                                ? Icons.play_circle_fill_rounded
                                : Icons.lock_outline_rounded),
                        color: isCompleted
                            ? AppTheme.successGreen
                            : (isUnlocked
                                ? AppTheme.primaryIndigo
                                : Colors.grey),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Day $day',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: isUnlocked ? null : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
