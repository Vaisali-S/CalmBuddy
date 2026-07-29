import '../remote/api_client.dart';
import '../models/mood_entry.dart';

class MoodRepository {
  final ApiClient _api;
  MoodRepository(this._api);

  Future<List<MoodEntry>> getTimeline() async {
    final res = await _api.get('/api/mood/timeline') as List<dynamic>;
    return res.map((e) => MoodEntry.fromJson(e)).toList();
  }
}