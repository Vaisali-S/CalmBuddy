import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../config/providers.dart';
import '../../data/models/chat_message.dart';

class ChatState {
  final List<ChatMessage> messages;
  final String? conversationId;
  final bool sending;

  const ChatState({this.messages = const [], this.conversationId, this.sending = false});

  ChatState copyWith({List<ChatMessage>? messages, String? conversationId, bool? sending}) => ChatState(
        messages: messages ?? this.messages,
        conversationId: conversationId ?? this.conversationId,
        sending: sending ?? this.sending,
      );
}

class ChatController extends StateNotifier<ChatState> {
  final Ref ref;
  ChatController(this.ref) : super(const ChatState());

  Future<void> send(String text) async {
    if (text.trim().isEmpty || state.sending) return;
    final userMsg = ChatMessage(role: 'user', content: text.trim());
    state = state.copyWith(messages: [...state.messages, userMsg], sending: true);

    try {
      final repo = ref.read(chatRepositoryProvider);
      final res = await repo.sendMessage(conversationId: state.conversationId, message: text.trim());
      final reply = ChatMessage(role: 'assistant', content: res['reply']);
      state = state.copyWith(
        messages: [...state.messages, reply],
        conversationId: res['conversationId'],
        sending: false,
      );
    } catch (_) {
      final fallback = ChatMessage(role: 'assistant', content: "I'm having trouble connecting right now. Try again in a moment?");
      state = state.copyWith(messages: [...state.messages, fallback], sending: false);
    }
  }
}

final chatControllerProvider = StateNotifierProvider<ChatController, ChatState>((ref) => ChatController(ref));