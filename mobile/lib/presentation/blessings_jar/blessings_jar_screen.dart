import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../config/theme.dart';
import '../../config/providers.dart';
import 'widgets/jar_visual.dart';

class BlessingsJarScreen extends ConsumerWidget {
  const BlessingsJarScreen({super.key});

  Future<void> _addEntry(BuildContext context, WidgetRef ref) async {
    final ctrl = TextEditingController();
    try {
      final result = await showModalBottomSheet<String>(
        context: context,
        isScrollControlled: true,
        builder: (context) => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 20, right: 20, top: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('What are you grateful for?', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 12),
              TextField(controller: ctrl, autofocus: true, maxLines: 3, decoration: const InputDecoration(border: OutlineInputBorder())),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton(onPressed: () => Navigator.pop(context, ctrl.text), child: const Text('Add to Jar')),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      );
      if (result == null || result.trim().isEmpty) return;

      final milestone = await ref.read(blessingRepositoryProvider).add(result.trim());
      ref.invalidate(blessingsProvider);
      if (milestone != null && context.mounted) {
        showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Milestone reached!'),
            content: Text("You've filled your jar with $milestone moments worth remembering."),
            actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Nice!'))],
          ),
        );
      }
    } on Exception catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error.toString())));
      }
    } finally {
      ctrl.dispose();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = Theme.of(context).calmColors;
    final dataAsync = ref.watch(blessingsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Blessings Jar')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addEntry(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Add Memory'),
      ),
      body: dataAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => _LoadError(
          message: 'Could not load your jar',
          onRetry: () => ref.invalidate(blessingsProvider),
        ),
        data: (data) {
          final capacity = data.nextMilestone ?? (data.count + 5).clamp(10, 999);
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              JarVisual(count: data.count, capacity: capacity),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  data.nextMilestone != null ? '${data.nextMilestone! - data.count} more to your next milestone' : 'Keep collecting moments',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              const SizedBox(height: 24),
              if (data.entries.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  child: Center(
                    child: Text(
                      'Fill your Blessings Jar with moments worth remembering.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                )
              else
                ...data.entries.map((entry) => Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(color: c.surface, borderRadius: BorderRadius.circular(16)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(entry.content, style: Theme.of(context).textTheme.bodyLarge),
                          const SizedBox(height: 6),
                          Text('${entry.createdAt.day}/${entry.createdAt.month}/${entry.createdAt.year}',
                              style: TextStyle(fontSize: 12, color: c.textMuted)),
                        ],
                      ),
                    )),
            ],
          );
        },
      ),
    );
  }
}

class _LoadError extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _LoadError({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 12),
            FilledButton.tonal(onPressed: onRetry, child: const Text('Try again')),
          ],
        ),
      ),
    );
  }
}
