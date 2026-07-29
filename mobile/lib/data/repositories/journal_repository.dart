import '../remote/api_client.dart';
import '../models/journal_entry.dart';

class JournalRepository {
  final ApiClient _api;
  JournalRepository(this._api);

  Future<List<JournalEntry>> getEntries() async {
    final res = await _api.get('/api/journal') as List<dynamic>;
    return res.map((e) => JournalEntry.fromJson(e)).toList();
  }

  Future<JournalEntry> createEntry({required String title, required String content, DateTime? entryDate}) async {
    final res = await _api.post('/api/journal', {
      'title': title,
      'content': content,
      if (entryDate != null) 'entryDate': entryDate.toIso8601String(),
    });
    return JournalEntry.fromJson(res);
  }
}