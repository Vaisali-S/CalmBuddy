import '../remote/api_client.dart';
import '../models/mood_entry.dart';

class MoodRepository {
  final ApiClient _api;
  MoodRepository(this._api);

  Future<List<MoodEntry>> getTimeline() async {
    final res = await _api.get('/api/mood/timeline');
    final items = res is List<dynamic> ? res : [];
    return items.whereType<Map<String, dynamic>>().map(MoodEntry.fromJson).toList();
  }
}
