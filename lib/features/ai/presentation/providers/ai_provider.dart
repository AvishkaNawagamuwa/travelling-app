import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/ai_repository.dart';
import '../../data/models/ai_message.dart';

// AI messages provider
final aiMessagesProvider =
    StateNotifierProvider<AIMessagesNotifier, List<AIMessage>>((ref) {
  return AIMessagesNotifier(ref);
});

// AI loading provider
final aiLoadingProvider = Provider<bool>((ref) {
  final messages = ref.watch(aiMessagesProvider);
  return messages.isNotEmpty && messages.last.isLoading;
});

class AIMessagesNotifier extends StateNotifier<List<AIMessage>> {
  final Ref _ref;

  AIMessagesNotifier(this._ref) : super([]);

  Future<void> sendMessage(String text) async {
    // Add user message
    final userMessage = AIMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      isUser: true,
      timestamp: DateTime.now(),
    );
    state = [...state, userMessage];

    // Add loading message
    final loadingMessage = AIMessage(
      id: '${DateTime.now().millisecondsSinceEpoch + 1}',
      text: '',
      isUser: false,
      timestamp: DateTime.now(),
      isLoading: true,
    );
    state = [...state, loadingMessage];

    try {
      // Get AI response
      final repository = _ref.read(aiRepositoryProvider);
      final response = await repository.generateItinerary(text);

      // Replace loading message with response
      final responseMessage = AIMessage(
        id: loadingMessage.id,
        text: response,
        isUser: false,
        timestamp: DateTime.now(),
      );

      state = [
        ...state.where((msg) => msg.id != loadingMessage.id),
        responseMessage,
      ];
    } catch (e) {
      // Replace loading with error message
      final errorMessage = AIMessage(
        id: loadingMessage.id,
        text: 'Sorry, I encountered an error. Please try again.',
        isUser: false,
        timestamp: DateTime.now(),
        isError: true,
      );

      state = [
        ...state.where((msg) => msg.id != loadingMessage.id),
        errorMessage,
      ];
    }
  }

  void clearChat() {
    state = [];
  }
}
