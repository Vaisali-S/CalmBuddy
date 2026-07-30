import '../remote/api_client.dart';
import '../models/journal_entry.dart';

class JournalRepository {
  final ApiClient _api;
  JournalRepository(this._api);

  Future<List<JournalEntry>> getEntries() async {
    final res = await _api.get('/api/journal');
    final items = res is List<dynamic> ? res : [];
    return items.whereType<Map<String, dynamic>>().map(JournalEntry.fromJson).toList();
  }

  Future<JournalEntry> createEntry({required String title, required String content, DateTime? entryDate}) async {
    final res = await _api.post('/api/journal', {
      'title': title,
      'content': content,
      if (entryDate != null) 'entryDate': entryDate.toIso8601String(),
    });
    return JournalEntry.fromJson(res is Map<String, dynamic> ? res : <String, dynamic>{});
  }
}
