# VocaSpeak – English Vocabulary & Articulation App

**Tagline:** *Learn Words. Speak Confidently.*

VocaSpeak is a cross-platform Flutter mobile application designed as a final-year college project to help students, job seekers, and non-native English speakers learn **10 new English words daily** in 10–15 minutes, practice pronunciation, take quizzes, and complete a **30-day learning challenge**.

---

## 1. Project Abstract

Many learners struggle with English fluency due to limited active vocabulary and lack of speaking practice. VocaSpeak addresses this by combining a **300-word offline-ready vocabulary curriculum** (with English meanings, Tamil & Hindi translations, synonyms, antonyms, and examples), **Text-to-Speech (TTS)**, **Speech-to-Text (STT)** word-matching practice, **daily 10-question quizzes**, **gamified 30-day streaks & badges**, and an **AI Speaking Practice** module with offline mock fallback.

---

## 2. System Architecture

- **Presentation Layer (`lib/screens/`, `lib/core/theme/`)**: Material Design 3 UI with Light/Dark themes, GoRouter navigation, and Riverpod state management.
- **Domain / State Layer (`lib/models/`, `lib/providers/`)**: Immutable data models (`UserModel`, `VocabularyWord`, `UserProgress`, `QuizResult`) and Riverpod `StateNotifier`s.
- **Data & Services Layer (`lib/repositories/`, `lib/services/`, `lib/data/`)**:
  - `VocabularyData`: 300 bundled words (10 words/day × 30 days).
  - `AuthRepository` & `ProgressRepository`: Firebase Auth + Cloud Firestore with automatic offline/guest fallback via `SharedPreferences`.
  - `TtsService`, `SpeechService`, `AiSpeakingService`, `NotificationService`.

---

## 3. Setup & Running Locally

1. **Install dependencies:**
   ```bash
   flutter pub get
   ```
2. **Run tests:**
   ```bash
   flutter test
   ```
3. **Run the app (works immediately in Guest/Offline Demo Mode):**
   ```bash
   flutter run
   ```

### Optional Firebase Setup
1. Create a Firebase project and enable **Email/Password Authentication** and **Cloud Firestore**.
2. Place `google-services.json` in `android/app/` and `GoogleService-Info.plist` in `ios/Runner/`.
3. Deploy `firestore.rules` to your Firestore instance.

---

## 4. Android APK & App Bundle Build

Configured with Application ID `com.vocaspeak.app` and permissions (`INTERNET`, `RECORD_AUDIO`, `POST_NOTIFICATIONS`).

```bash
flutter build apk --release
flutter build appbundle --release
```
Output APK: `build/app/outputs/flutter-apk/app-release.apk`

---

## 5. iOS IPA Build (macOS + Xcode required)

Configured with Bundle Identifier `com.vocaspeak.app`, `NSMicrophoneUsageDescription`, and `NSSpeechRecognitionUsageDescription` in `ios/Runner/Info.plist`.

1. Open `ios/Runner.xcworkspace` in Xcode, select your Apple Developer Team, and configure signing & provisioning profiles.
2. Build the IPA:
   ```bash
   flutter build ipa --release
   ```

---

## 6. Future Enhancements
- Cloud-hosted Gemini API proxy for real-time conversational AI feedback.
- Spaced-repetition (SM-2) scheduling notifications.
- Community leaderboards and peer speaking rooms.

---

## 7. Viva Questions & Answers

1. **Why did you choose Flutter & Riverpod?**  
   Flutter provides a single codebase for Android and iOS with native performance. Riverpod offers compile-safe state management and easy testability.
2. **How does the app work without internet or Firebase credentials?**  
   All 300 words are bundled locally in `VocabularyData`, user progress is cached in `SharedPreferences`, and `AiSpeakingService` falls back to a realistic offline mock coach.
3. **How is pronunciation evaluated?**  
   `SpeechService` converts user speech to text via `speech_to_text` and computes a normalized word-matching score against the target sentence (explicitly noted as practice matching, not a clinical assessment).
4. **How are API keys protected?**  
   Secret API keys are never stored in Flutter source code; `AiSpeakingService` calls an optional secure backend proxy URL.
