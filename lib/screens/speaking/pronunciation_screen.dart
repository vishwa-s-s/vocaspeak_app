import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';
import '../../providers/app_providers.dart';
import '../../services/speech_service.dart';

class PronunciationScreen extends ConsumerStatefulWidget {
  const PronunciationScreen({super.key});

  @override
  ConsumerState<PronunciationScreen> createState() =>
      _PronunciationScreenState();
}

class _PronunciationScreenState extends ConsumerState<PronunciationScreen> {
  final List<String> _prompts = const [
    'Articulate your ideas clearly during the presentation.',
    'Resilient teams adapt quickly to new challenges.',
    'Consistent daily practice builds speaking confidence.',
    'Thank you for your candid and constructive feedback.',
  ];

  int _index = 0;
  bool _isListening = false;
  String _recognized = '';
  SpeechMatchResult? _result;
  String? _permissionError;

  Future<void> _toggleRecord() async {
    final speech = ref.read(speechServiceProvider);
    if (_isListening) {
      await speech.stopListening();
      setState(() {
        _isListening = false;
        _result = speech.evaluateMatch(
          expected: _prompts[_index],
          recognized: _recognized,
        );
      });
      return;
    }

    final ok = await speech.requestPermissionAndInit();
    if (!ok) {
      setState(() {
        _permissionError =
            'Microphone permission denied or speech recognition unavailable.';
      });
      return;
    }

    setState(() {
      _permissionError = null;
      _isListening = true;
      _recognized = '';
      _result = null;
    });

    await speech.startListening(
      onResult: (text) {
        if (mounted) {
          setState(() => _recognized = text);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final prompt = _prompts[_index];

    return Scaffold(
      appBar: AppBar(title: const Text('Pronunciation Practice')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Sentence ${_index + 1} of ${_prompts.length}',
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    prompt,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      ElevatedButton.icon(
                        onPressed: () =>
                            ref.read(ttsServiceProvider).speak(prompt),
                        icon: const Icon(Icons.volume_up_rounded),
                        label: const Text('Listen'),
                      ),
                      const SizedBox(width: 12),
                      OutlinedButton(
                        onPressed: () => setState(() {
                          _index = (_index + 1) % _prompts.length;
                          _recognized = '';
                          _result = null;
                        }),
                        child: const Text('Next Sentence'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          if (_permissionError != null)
            Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: AppTheme.errorRed.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(_permissionError!,
                  style: const TextStyle(color: AppTheme.errorRed)),
            ),
          Center(
            child: GestureDetector(
              onTap: _toggleRecord,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: _isListening
                      ? AppTheme.errorRed
                      : AppTheme.primaryIndigo,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _isListening ? Icons.stop_rounded : Icons.mic_rounded,
                  size: 44,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              _isListening ? 'Listening... Tap to stop' : 'Tap mic to speak',
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          const SizedBox(height: 20),
          if (_recognized.isNotEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Recognized Speech:',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    Text(_recognized),
                  ],
                ),
              ),
            ),
          if (_result != null) ...[
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Word Match Score: ${_result!.matchPercentage.toStringAsFixed(0)}%',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryIndigo,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Matched: ${_result!.matchedWords.join(', ')}',
                      style: const TextStyle(color: AppTheme.successGreen),
                    ),
                    if (_result!.missedWords.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Missed: ${_result!.missedWords.join(', ')}',
                        style: const TextStyle(color: AppTheme.errorRed),
                      ),
                    ],
                    const SizedBox(height: 8),
                    Text(
                      'Note: Basic word-matching score for practice, not a clinical pronunciation assessment.',
                      style:
                          TextStyle(fontSize: 11, color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
