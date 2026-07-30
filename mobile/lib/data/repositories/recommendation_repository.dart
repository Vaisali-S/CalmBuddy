import '../remote/api_client.dart';
import '../models/recommendation.dart';

class RecommendationRepository {
  final ApiClient _api;
  RecommendationRepository(this._api);

  Future<DailyRecommendation> getToday() async {
    final res = await _api.get('/api/recommendations/today');
    return DailyRecommendation.fromJson(res is Map<String, dynamic> ? res : <String, dynamic>{});
  }
}
