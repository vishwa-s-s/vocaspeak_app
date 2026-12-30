import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../providers/app_providers.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateProvider);
    final progress = ref.watch(userProgressProvider);
    final isDark = ref.watch(themeModeProvider) == ThemeMode.dark;
    final storage = ref.watch(localStorageProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Profile & Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 32,
                    child: Text(
                      (user?.name ?? 'L')[0].toUpperCase(),
                      style: const TextStyle(
                          fontSize: 26, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(user?.name ?? 'Guest Learner',
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        Text(user?.email ?? 'guest@vocaspeak.app',
                            style: TextStyle(color: Colors.grey.shade600)),
                        const SizedBox(height: 4),
                        Chip(
                          label: Text(user?.learningLevel ?? 'Beginner'),
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.book_rounded),
                  title: const Text('Total Words Learned'),
                  trailing: Text('${progress.learnedWordIds.length}',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
                ListTile(
                  leading: const Icon(Icons.local_fire_department_rounded),
                  title: const Text('Current Streak'),
                  trailing: Text('${progress.currentStreak} Days',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
                ListTile(
                  leading: const Icon(Icons.quiz_rounded),
                  title: const Text('Highest Quiz Score'),
                  trailing: Text('${progress.highestQuizScore}/10',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
                ListTile(
                  leading: const Icon(Icons.calendar_today_rounded),
                  title: const Text('Completed Challenge Days'),
                  trailing: Text('${progress.completedDays.length}/30',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          if (progress.badges.isNotEmpty) ...[
            const Text('Earned Badges',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: progress.badges
                  .map((b) => Chip(
                        avatar: const Icon(Icons.emoji_events, size: 18),
                        label: Text(b),
                      ))
                  .toList(),
            ),
            const SizedBox(height: 12),
          ],
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  secondary: const Icon(Icons.dark_mode_rounded),
                  title: const Text('Dark Mode'),
                  value: isDark,
                  onChanged: (_) =>
                      ref.read(themeModeProvider.notifier).toggle(),
                ),
                ListTile(
                  leading: const Icon(Icons.notifications_active_outlined),
                  title: const Text('Test Daily Reminder'),
                  onTap: () => ref
                      .read(notificationServiceProvider)
                      .showSampleReminder(
                        title: 'VocaSpeak Daily Reminder',
                        body: 'Time to learn your 10 new English words today!',
                      ),
                ),
                ListTile(
                  leading: const Icon(Icons.language_rounded),
                  title: const Text('Translation Language'),
                  subtitle: Text(storage.languagePref),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: () async {
              await ref.read(authStateProvider.notifier).signOut();
              if (context.mounted) context.go('/auth');
            },
            icon: const Icon(Icons.logout_rounded),
            label: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
