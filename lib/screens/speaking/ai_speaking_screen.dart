import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/app_providers.dart';
import '../../services/ai_speaking_service.dart';

class AiSpeakingScreen extends ConsumerStatefulWidget {
  const AiSpeakingScreen({super.key});

  @override
  ConsumerState<AiSpeakingScreen> createState() => _AiSpeakingScreenState();
}

class _AiSpeakingScreenState extends ConsumerState<AiSpeakingScreen> {
  final List<String> _scenarios = const [
    'Job Interview',
    'Daily Conversation',
    'Group Discussion',
    'Workplace Meeting',
    'One-Minute Topic',
  ];

  String _selectedScenario = 'Job Interview';
  final _ctrl = TextEditingController();
  bool _loading = false;
  AiSpeakingFeedback? _feedback;

  Future<void> _send() async {
    if (_ctrl.text.trim().isEmpty) return;
    setState(() => _loading = true);
    final res = await ref.read(aiSpeakingServiceProvider).getFeedback(
          scenario: _selectedScenario,
          userMessage: _ctrl.text.trim(),
        );
    if (mounted) {
      setState(() {
        _feedback = res;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Speaking Practice')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DropdownButtonFormField<String>(
            initialValue: _selectedScenario,
            decoration: const InputDecoration(labelText: 'Select Scenario'),
            items: _scenarios
                .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                .toList(),
            onChanged: (val) {
              if (val != null) setState(() => _selectedScenario = val);
            },
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _ctrl,
            maxLines: 4,
            decoration: const InputDecoration(
              hintText: 'Type or dictate your response in English...',
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: _loading ? null : _send,
            icon: const Icon(Icons.auto_awesome),
            label: Text(_loading ? 'Analyzing...' : 'Get AI Feedback'),
          ),
          if (_feedback != null) ...[
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Coach Feedback',
                            style: TextStyle(
                                fontSize: 17, fontWeight: FontWeight.bold)),
                        if (_feedback!.isMock)
                          const Chip(
                            label: Text('Offline Demo',
                                style: TextStyle(fontSize: 11)),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(_feedback!.reply),
                    const Divider(height: 24),
                    const Text('Grammar Tip',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    Text(_feedback!.grammarCorrection),
                    const SizedBox(height: 12),
                    const Text('Vocabulary Suggestions',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    ..._feedback!.vocabularySuggestions
                        .map((v) => Text('• $v')),
                    const SizedBox(height: 12),
                    const Text('Confidence Tip',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    Text(_feedback!.confidenceTip),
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
