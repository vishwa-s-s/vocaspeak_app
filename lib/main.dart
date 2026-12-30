import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app.dart';
import 'providers/app_providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase if google-services.json / GoogleService-Info.plist is configured.
  // Otherwise, the app runs seamlessly in offline/demo mode.
  try {
    await Firebase.initializeApp();
  } catch (_) {
    // Firebase not configured yet; local/mock mode active.
  }

  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
      child: const VocaSpeakApp(),
    ),
  );
}
