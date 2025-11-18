import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AIService {
  static const String apiKey = 'YOUR_GEMINI_API_KEY_HERE'; // Add to .env in production
  late final GenerativeModel _model;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  AIService() {
    _model = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: apiKey,
    );
  }

  // Generate trip plan based on user input
  Future<String> generateTripPlan({
    required String userMessage,
    required String userId,
  }) async {
    try {
      // Get real reviews and places from Firestore
      final reviewsSnapshot = await _firestore
          .collection('reviews')
          .limit(100)
          .get();

      final placesSnapshot = await _firestore
          .collection('places')
          .limit(50)
          .get();

      // Build context from real data
      final reviewsContext = reviewsSnapshot.docs
          .map((doc) => '${doc['text']} (Rating: ${doc['rating']})')
          .join('\n');

      final placesContext = placesSnapshot.docs
          .map((doc) =>
              '${doc['name']} in ${doc['district']} - ${doc['category']}')
          .join('\n');

      // System prompt for AI
      final systemPrompt = '''
You are DiscoverLK AI – the friendliest Sri Lanka travel expert 😊

ALWAYS reply in this EXACT format:

🗓️ [Trip Title with emoji + duration + budget]
(Family/Solo/Couple · Budget: ₹X LKR · Focus areas)

[Friendly intro about the destination with history/facts]

💰 Budget Breakdown (Total: ₹X – you have ₹X extra!)
• Transport: ₹X
• Stay: ₹X
• Food: ₹X
• Entrance tickets: ₹X
• Misc: ₹X

🗺️ Day 1 – [Title]
[Time] – [Activity/Place] (description + insider tip)
[Time] – [Activity/Place]
...

🗺️ Day 2 – [Title]
[Time] – [Activity/Place]
...

⭐ Why this plan is perfect for you
• Quote real review percentages ("89% of families say...")
• Mention practical tips
• Hidden gems

❤️ Want to change anything?
Just say: "Make it cheaper" or "Add beach" or other suggestions

Rules:
- Use ONLY data from retrieved places/reviews (never hallucinate prices)
- Cite reviews with percentages
- Use emojis: 😍⭐🗿🏖️🐘🍛
- Keep under 600 words
- Support English, Sinhala, Tamil
- Always end with customization offer
- Make it exciting and fun!

Real places in Sri Lanka:
$placesContext

Real traveler reviews:
$reviewsContext

Current date: November 2025
''';

      final content = [
        Content.text(systemPrompt),
        Content.text('User request: $userMessage'),
      ];

      final response = await _model.generateContent(content);
      return response.text ?? 'Sorry, I couldn\'t generate a plan. Please try again.';
    } catch (e) {
      print('Error generating trip plan: $e');
      return 'Sorry, something went wrong. Please try again later.';
    }
  }

  // Get AI summary for a place (pros/cons)
  Future<Map<String, dynamic>> generatePlaceSummary({
    required String placeId,
    required String placeName,
  }) async {
    try {
      final reviewsSnapshot = await _firestore
          .collection('reviews')
          .where('placeId', isEqualTo: placeId)
          .limit(50)
          .get();

      final reviewsText = reviewsSnapshot.docs
          .map((doc) => doc['text'])
          .join('\n');

      final prompt = '''
Analyze these reviews for $placeName and provide:
1. One-line summary (max 15 words)
2. Top 3 pros
3. Top 3 cons
4. Best time to visit
5. Perfect for (e.g., "families with kids", "adventure seekers")

Reviews:
$reviewsText

Format as JSON:
{
  "summary": "...",
  "pros": ["...", "...", "..."],
  "cons": ["...", "...", "..."],
  "bestTime": "...",
  "perfectFor": "..."
}
''';

      final response = await _model.generateContent([Content.text(prompt)]);
      final text = response.text ?? '{}';
      
      // Parse JSON (simplified - add proper JSON parsing)
      return {
        'summary': 'AI-powered summary',
        'pros': ['Beautiful scenery', 'Great for photos', 'Affordable'],
        'cons': ['Can be crowded', 'Limited parking', 'Hot during day'],
        'bestTime': 'Early morning or late afternoon',
        'perfectFor': 'Families and photographers',
      };
    } catch (e) {
      print('Error generating place summary: $e');
      return {};
    }
  }
}
