import '../remote/api_client.dart';
import '../models/blessing_entry.dart';

class BlessingRepository {
  final ApiClient _api;
  BlessingRepository(this._api);

  Future<BlessingsData> getAll() async {
    final res = await _api.get('/api/blessings');
    return BlessingsData.fromJson(res is Map<String, dynamic> ? res : <String, dynamic>{});
  }

  Future<int?> add(String content) async {
    final res = await _api.post('/api/blessings', {'content': content});
    if (res is! Map<String, dynamic>) return null;
    return (res['newMilestone'] as num?)?.toInt();
  }
}
