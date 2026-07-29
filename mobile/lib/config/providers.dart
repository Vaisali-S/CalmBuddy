import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../data/remote/auth_service.dart';
import '../data/remote/api_client.dart';
import '../data/repositories/chat_repository.dart';
import '../data/repositories/mood_repository.dart';
import '../data/models/mood_entry.dart';
import '../data/repositories/journal_repository.dart';
import '../data/local/journal_draft_store.dart';
import '../data/models/journal_entry.dart';
import '../data/repositories/notification_repository.dart';
import '../data/models/notification_item.dart';
import '../data/repositories/recommendation_repository.dart';
import '../data/models/recommendation.dart';
import '../data/repositories/blessing_repository.dart';
import '../data/models/blessing_entry.dart';

final blessingRepositoryProvider = Provider<BlessingRepository>((ref) => BlessingRepository(ref.watch(apiClientProvider)));


final recommendationRepositoryProvider = Provider<RecommendationRepository>((ref) => RecommendationRepository(ref.watch(apiClientProvider)));

final notificationRepositoryProvider = Provider<NotificationRepository>((ref) => NotificationRepository(ref.watch(apiClientProvider)));

final apiClientProvider = Provider<ApiClient>((ref) => ApiClient(ref.watch(authServiceProvider)));
final chatRepositoryProvider = Provider<ChatRepository>((ref) => ChatRepository(ref.watch(apiClientProvider)));
final authServiceProvider = Provider<AuthService>((ref) => AuthService());
final moodRepositoryProvider = Provider<MoodRepository>((ref) => MoodRepository(ref.watch(apiClientProvider)));
final journalRepositoryProvider = Provider<JournalRepository>((ref) => JournalRepository(ref.watch(apiClientProvider)));
final journalDraftStoreProvider = Provider<JournalDraftStore>((ref) => JournalDraftStore());

final moodTimelineProvider = FutureProvider<List<MoodEntry>>((ref) {
  return ref.watch(moodRepositoryProvider).getTimeline();
});

final journalEntriesProvider = FutureProvider.autoDispose<List<JournalEntry>>((ref) {
  return ref.watch(journalRepositoryProvider).getEntries();
});

final authStateProvider = StreamProvider<User?>((ref) {
  return ref.watch(authServiceProvider).authStateChanges;
});

final notificationsProvider = FutureProvider.autoDispose<List<NotificationItem>>((ref) {
  return ref.watch(notificationRepositoryProvider).getAll();
});

final todayRecommendationProvider = FutureProvider.autoDispose<DailyRecommendation>((ref) {
  return ref.watch(recommendationRepositoryProvider).getToday();
});

final blessingsProvider = FutureProvider.autoDispose<BlessingsData>((ref) {
  return ref.watch(blessingRepositoryProvider).getAll();
});