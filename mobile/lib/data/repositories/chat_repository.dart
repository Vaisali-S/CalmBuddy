import '../remote/api_client.dart';
import '../models/chat_message.dart';
import '../models/conversation_summary.dart';

class ChatRepository {
  final ApiClient _api;
  ChatRepository(this._api);

  Future<Map<String, dynamic>> sendMessage({String? conversationId, required String message}) async {
    final res = await _api.post('/api/chat/message', {
      if (conversationId != null) 'conversationId': conversationId,
      'message': message,
    });
    return res as Map<String, dynamic>;
  }

  Future<List<dynamic>> getConversations() async {
    return await _api.get('/api/chat/conversations') as List<dynamic>;
  }

  Future<List<ConversationSummary>> getConversationSummaries({String? search}) async {
    final query = search != null && search.isNotEmpty ? '?search=${Uri.encodeComponent(search)}' : '';
    final res = await _api.get('/api/chat/conversations$query') as List<dynamic>;
    return res.map((e) => ConversationSummary.fromJson(e)).toList();
  }
}