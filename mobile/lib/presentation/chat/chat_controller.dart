import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../config/providers.dart';
import '../../data/models/chat_message.dart';
import '../../data/models/comfort_message.dart';

class ChatState {
  final List<ChatMessage> messages;
  final String? conversationId;
  final bool sending;
  final ComfortMessage? pendingComfort;

  const ChatState({this.messages = const [], this.conversationId, this.sending = false, this.pendingComfort});

  ChatState copyWith({List<ChatMessage>? messages, String? conversationId, bool? sending, ComfortMessage? pendingComfort, bool clearComfort = false}) =>
      ChatState(
        messages: messages ?? this.messages,
        conversationId: conversationId ?? this.conversationId,
        sending: sending ?? this.sending,
        pendingComfort: clearComfort ? null : (pendingComfort ?? this.pendingComfort),
      );
}

class ChatController extends StateNotifier<ChatState> {
  final Ref ref;
  ChatController(this.ref) : super(const ChatState());

  Future<void> send(String text) async {
    if (text.trim().isEmpty || state.sending) return;
    final userMsg = ChatMessage(role: 'user', content: text.trim());
    state = state.copyWith(messages: [...state.messages, userMsg], sending: true, clearComfort: true);

    try {
      final repo = ref.read(chatRepositoryProvider);
      final res = await repo.sendMessage(conversationId: state.conversationId, message: text.trim());
      final replyText = res['reply']?.toString().trim();
      final reply = ChatMessage(
        role: 'assistant',
        content: replyText?.isNotEmpty == true ? replyText! : "I'm here with you. Tell me a little more.",
        emotion: res['emotion']?.toString(),
      );

      ComfortMessage? comfort;
      if (res['comfortMessage'] is Map<String, dynamic>) {
        comfort = ComfortMessage.fromJson(res['comfortMessage']);
      }

      state = state.copyWith(
        messages: [...state.messages, reply],
        conversationId: res['conversationId']?.toString(),
        sending: false,
        pendingComfort: comfort,
      );
    } catch (_) {
      final fallback = ChatMessage(role: 'assistant', content: "I'm having trouble connecting right now. Try again in a moment?");
      state = state.copyWith(messages: [...state.messages, fallback], sending: false);
    }
  }

  void dismissComfort() => state = state.copyWith(clearComfort: true);
}

final chatControllerProvider = StateNotifierProvider<ChatController, ChatState>((ref) => ChatController(ref));
