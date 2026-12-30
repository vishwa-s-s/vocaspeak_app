import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../screens/authentication/auth_screen.dart';
import '../../screens/challenge/challenge_screen.dart';
import '../../screens/dictionary/dictionary_screen.dart';
import '../../screens/home/home_screen.dart';
import '../../screens/home/main_shell.dart';
import '../../screens/onboarding/onboarding_screen.dart';
import '../../screens/profile/profile_screen.dart';
import '../../screens/quiz/quiz_screen.dart';
import '../../screens/speaking/ai_speaking_screen.dart';
import '../../screens/speaking/pronunciation_screen.dart';
import '../../screens/splash/splash_screen.dart';
import '../../screens/vocabulary/daily_vocabulary_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/auth',
        builder: (context, state) => const AuthScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: '/home',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/dictionary',
            builder: (context, state) => const DictionaryScreen(),
          ),
          GoRoute(
            path: '/practice',
            builder: (context, state) => const PronunciationScreen(),
          ),
          GoRoute(
            path: '/quiz',
            builder: (context, state) {
              final day = int.tryParse(state.uri.queryParameters['day'] ?? '1') ?? 1;
              return QuizScreen(dayNumber: day);
            },
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/daily-vocabulary',
        builder: (context, state) {
          final day = int.tryParse(state.uri.queryParameters['day'] ?? '1') ?? 1;
          return DailyVocabularyScreen(dayNumber: day);
        },
      ),
      GoRoute(
        path: '/challenge',
        builder: (context, state) => const ChallengeScreen(),
      ),
      GoRoute(
        path: '/ai-speaking',
        builder: (context, state) => const AiSpeakingScreen(),
      ),
    ],
  );
});
