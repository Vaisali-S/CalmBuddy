import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../config/theme.dart';
import '../../config/providers.dart';
import '../../core/utils/emotion_style.dart';
import '../../data/models/conversation_summary.dart';

final _searchQueryProvider = StateProvider<String>((ref) => '');

final _conversationsProvider = FutureProvider.autoDispose<List<ConversationSummary>>((ref) {
  final query = ref.watch(_searchQueryProvider);
  return ref.watch(chatRepositoryProvider).getConversationSummaries(search: query);
});

class ConversationHistoryScreen extends ConsumerWidget {
  const ConversationHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = Theme.of(context).calmColors;
    final convosAsync = ref.watch(_conversationsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Conversation History')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search conversations',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (v) => ref.read(_searchQueryProvider.notifier).state = v,
            ),
          ),
          Expanded(
            child: convosAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (_, __) => Center(child: Text('Could not load history', style: Theme.of(context).textTheme.bodyMedium)),
              data: (convos) {
                if (convos.isEmpty) {
                  return Center(child: Text('No conversations yet', style: Theme.of(context).textTheme.bodyMedium));
                }
                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: convos.length,
                  itemBuilder: (context, i) {
                    final conv = convos[i];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(color: c.surface, borderRadius: BorderRadius.circular(18)),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 10, height: 10,
                            margin: const EdgeInsets.only(top: 6),
                            decoration: BoxDecoration(color: EmotionStyle.colorFor(conv.dominantEmotion), shape: BoxShape.circle),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(conv.title, style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
                                const SizedBox(height: 4),
                                Text(conv.preview, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodyMedium),
                                const SizedBox(height: 6),
                                Text('${conv.messageCount} messages', style: TextStyle(fontSize: 12, color: c.textMuted)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}