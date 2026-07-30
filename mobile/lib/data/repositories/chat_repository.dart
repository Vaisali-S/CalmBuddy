import '../remote/api_client.dart';
import '../models/conversation_summary.dart';

class ChatRepository {
  final ApiClient _api;
  ChatRepository(this._api);

  Future<Map<String, dynamic>> sendMessage({String? conversationId, required String message}) async {
    final res = await _api.post('/api/chat/message', {
      if (conversationId != null) 'conversationId': conversationId,
      'message': message,
    });
    return res is Map<String, dynamic> ? res : <String, dynamic>{};
  }

  Future<List<dynamic>> getConversations() async {
    final res = await _api.get('/api/chat/conversations');
    return res is List<dynamic> ? res : [];
  }

  Future<List<ConversationSummary>> getConversationSummaries({String? search}) async {
    final query = search != null && search.isNotEmpty ? '?search=${Uri.encodeComponent(search)}' : '';
    final res = await _api.get('/api/chat/conversations$query');
    final items = res is List<dynamic> ? res : [];
    return items
        .whereType<Map<String, dynamic>>()
        .map(ConversationSummary.fromJson)
        .toList();
  }
}
