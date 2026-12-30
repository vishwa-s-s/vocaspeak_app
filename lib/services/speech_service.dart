import 'package:permission_handler/permission_handler.dart';
import 'package:speech_to_text/speech_to_text.dart';

class SpeechMatchResult {
  final String recognizedText;
  final List<String> expectedWords;
  final List<String> matchedWords;
  final List<String> missedWords;
  final double matchPercentage;

  const SpeechMatchResult({
    required this.recognizedText,
    required this.expectedWords,
    required this.matchedWords,
    required this.missedWords,
    required this.matchPercentage,
  });
}

class SpeechService {
  final SpeechToText _speech = SpeechToText();
  bool _isAvailable = false;

  Future<bool> requestPermissionAndInit() async {
    final status = await Permission.microphone.request();
    if (!status.isGranted) {
      return false;
    }
    _isAvailable = await _speech.initialize();
    return _isAvailable;
  }

  bool get isListening => _speech.isListening;

  Future<void> startListening({
    required void Function(String recognizedText) onResult,
  }) async {
    if (!_isAvailable) {
      final ok = await requestPermissionAndInit();
      if (!ok) return;
    }
    await _speech.listen(
      onResult: (result) {
        onResult(result.recognizedWords);
      },
      listenOptions: SpeechListenOptions(localeId: 'en_US'),
    );
  }

  Future<void> stopListening() async {
    await _speech.stop();
  }

  /// Compares recognized words against expected words using normalized token matching.
  /// Note: This is a basic word-matching score, not a clinical pronunciation assessment.
  SpeechMatchResult evaluateMatch({
    required String expected,
    required String recognized,
  }) {
    List<String> normalize(String s) => s
        .toLowerCase()
        .replaceAll(RegExp(r'[^\w\s]'), '')
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();

    final expectedTokens = normalize(expected);
    final recognizedTokens = normalize(recognized);

    final matched = <String>[];
    final missed = <String>[];

    for (final word in expectedTokens) {
      if (recognizedTokens.contains(word)) {
        matched.add(word);
      } else {
        missed.add(word);
      }
    }

    final score = expectedTokens.isEmpty
        ? 0.0
        : (matched.length / expectedTokens.length) * 100.0;

    return SpeechMatchResult(
      recognizedText: recognized,
      expectedWords: expectedTokens,
      matchedWords: matched,
      missedWords: missed,
      matchPercentage: score,
    );
  }
}
