import 'dart:convert';
import 'package:http/http.dart' as http;

class AiSpeakingFeedback {
  final String reply;
  final String grammarCorrection;
  final List<String> vocabularySuggestions;
  final String confidenceTip;
  final bool isMock;

  const AiSpeakingFeedback({
    required this.reply,
    required this.grammarCorrection,
    required this.vocabularySuggestions,
    required this.confidenceTip,
    this.isMock = true,
  });
}

class AiSpeakingService {
  /// Optional secure backend proxy URL (never store Gemini API keys in Flutter client code).
  final String? backendProxyUrl;

  AiSpeakingService({this.backendProxyUrl});

  Future<AiSpeakingFeedback> getFeedback({
    required String scenario,
    required String userMessage,
  }) async {
    if (backendProxyUrl != null && backendProxyUrl!.isNotEmpty) {
      try {
        final response = await http
            .post(
              Uri.parse(backendProxyUrl!),
              headers: {'Content-Type': 'application/json'},
              body: jsonEncode({
                'scenario': scenario,
                'message': userMessage,
              }),
            )
            .timeout(const Duration(seconds: 12));

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body) as Map<String, dynamic>;
          return AiSpeakingFeedback(
            reply: data['reply'] as String? ?? 'Good effort! Keep practicing.',
            grammarCorrection: data['grammarCorrection'] as String? ??
                'No major grammar issues detected.',
            vocabularySuggestions:
                List<String>.from(data['vocabularySuggestions'] ?? const []),
            confidenceTip: data['confidenceTip'] as String? ??
                'Maintain steady pace and clear articulation.',
            isMock: false,
          );
        }
      } catch (_) {
        // Fall back gracefully to offline mock AI service
      }
    }

    return _mockResponse(scenario, userMessage);
  }

  AiSpeakingFeedback _mockResponse(String scenario, String userMessage) {
    final trimmed = userMessage.trim();
    final wordCount = trimmed.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).length;

    String grammar = 'Your sentence structure is clear.';
    if (trimmed.toLowerCase().contains('i am agree')) {
      grammar = 'Use "I agree" instead of "I am agree".';
    } else if (trimmed.toLowerCase().contains('discuss about')) {
      grammar = 'Use "discuss [topic]" without "about".';
    } else if (wordCount < 5) {
      grammar = 'Try expanding your response into a complete 2–3 sentence thought.';
    }

    final suggestions = <String>[
      'Articulate — express ideas clearly',
      'Collaborate — work effectively with others',
      'Pragmatic — focus on practical solutions',
    ];

    final replies = {
      'Job Interview':
          'Great start! In an interview, frame your answer using the STAR method (Situation, Task, Action, Result) to sound more structured.',
      'Daily Conversation':
          'That sounds natural! Adding a follow-up question keeps daily conversations engaging.',
      'Group Discussion':
          'Strong point! In a group discussion, politely acknowledge others before presenting your perspective.',
      'Workplace Meeting':
          'Clear update! Summarizing your next action item at the end makes meeting updates impactful.',
      'One-Minute Topic':
          'Nice flow! Open with a clear thesis sentence, give two supporting points, and end with a concise takeaway.',
    };

    return AiSpeakingFeedback(
      reply: replies[scenario] ??
          'Well spoken! Keep practicing daily to build fluency.',
      grammarCorrection: grammar,
      vocabularySuggestions: suggestions,
      confidenceTip: wordCount >= 10
          ? 'Good length! Focus on pausing briefly between clauses for clarity.'
          : 'Speak at a calm, steady pace and aim for at least 2–3 full sentences.',
      isMock: true,
    );
  }
}
