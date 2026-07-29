import '../remote/api_client.dart';
import '../models/notification_item.dart';

class NotificationRepository {
  final ApiClient _api;
  NotificationRepository(this._api);

  Future<List<NotificationItem>> getAll() async {
    final res = await _api.get('/api/comfort') as List<dynamic>;
    return res.map((e) => NotificationItem.fromJson(e)).toList();
  }
}