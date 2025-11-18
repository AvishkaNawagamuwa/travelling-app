import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

final aiRepositoryProvider = Provider<AIRepository>((ref) {
  return AIRepository();
});

class AIRepository {
  // TODO: Add your Gemini API key here
  // Get free API key from: https://makersuite.google.com/app/apikey
  static const String _apiKey = 'YOUR_GEMINI_API_KEY_HERE';

  late final GenerativeModel _model;

  AIRepository() {
    _model = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: _apiKey,
      systemInstruction: Content.system(_systemPrompt),
    );
  }

  static const String _systemPrompt = '''
You are DiscoverLK AI – the friendliest Sri Lanka travel expert 😊

User is planning a trip. Always reply in this EXACT format:

1. Big title with emoji + duration + budget
2. Budget breakdown table (real 2025 prices in LKR)
3. Day-by-day schedule with time, place name, short description
4. Why this plan is perfect (quote real reviews % when possible)
5. Offer changes + mention you can save itinerary

Rules:
- Use realistic 2025 Sri Lankan prices (transport, hotels, food, tickets)
- Make it exciting and fun – use emojis 😍⭐🗿
- Support English, Sinhala, Tamil
- If foreigner → mention English-speaking guides
- Always end with "Want to change anything?"
- Keep under 600 words
- Focus on popular Sri Lankan destinations: Colombo, Kandy, Ella, Yala, Galle, Anuradhapura, Polonnaruwa, Sigiriya, Nuwara Eliya, Mirissa, Arugam Bay, etc.
- Include local experiences and hidden gems
- Mention best months to visit
- Consider family-friendly vs adventure vs cultural trips
''';

  Future<String> generateItinerary(String userMessage) async {
    try {
      final response = await _model.generateContent([
        Content.text(userMessage),
      ]);

      return response.text ?? 'Sorry, I couldn\'t generate a response.';
    } catch (e) {
      throw Exception('Failed to generate itinerary: $e');
    }
  }

  Future<String> continueConversation(
    List<Map<String, String>> history,
    String userMessage,
  ) async {
    try {
      final chat = _model.startChat(
        history: history
            .map((msg) => Content(
                  msg['role']!,
                  [TextPart(msg['content']!)],
                ))
            .toList(),
      );

      final response = await chat.sendMessage(Content.text(userMessage));
      return response.text ?? 'Sorry, I couldn\'t generate a response.';
    } catch (e) {
      throw Exception('Failed to continue conversation: $e');
    }
  }
}
