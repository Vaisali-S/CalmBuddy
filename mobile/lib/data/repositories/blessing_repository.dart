import '../remote/api_client.dart';
import '../models/blessing_entry.dart';

class BlessingRepository {
  final ApiClient _api;
  BlessingRepository(this._api);

  Future<BlessingsData> getAll() async {
    final res = await _api.get('/api/blessings') as Map<String, dynamic>;
    return BlessingsData.fromJson(res);
  }

  Future<int?> add(String content) async {
    final res = await _api.post('/api/blessings', {'content': content}) as Map<String, dynamic>;
    return res['newMilestone'] as int?;
  }
}