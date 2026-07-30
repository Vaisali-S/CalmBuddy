import '../remote/api_client.dart';
import '../models/notification_item.dart';

class NotificationRepository {
  final ApiClient _api;
  NotificationRepository(this._api);

  Future<List<NotificationItem>> getAll() async {
    final res = await _api.get('/api/comfort');
    final items = res is List<dynamic> ? res : [];
    return items.whereType<Map<String, dynamic>>().map(NotificationItem.fromJson).toList();
  }
}
