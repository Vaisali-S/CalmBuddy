import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../config/theme.dart';
import '../../config/providers.dart';
import '../../core/widgets/glow_orb.dart';
import '../../core/utils/emotion_style.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  String _greeting() {
    final h = DateTime.now().hour;
    if (h < 12) return 'Good Morning';
    if (h < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = Theme.of(context).calmColors;
    final moodAsync = ref.watch(moodTimelineProvider);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: AppGradients.accent(c),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${_greeting()}, Adeline!',
                              style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700)),
                          const SizedBox(height: 4),
                          const Text('How are you feeling today?', style: TextStyle(color: Colors.white70)),
                        ],
                      ),
                    ),
                    const GlowOrb(size: 48),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(child: _ActionCard(
                    icon: Icons.chat_bubble_outline,
                    label: 'Start a new Conversation',
                    onTap: () => context.push('/chat'),
                  )),
                  const SizedBox(width: 12),
                  Expanded(child: _ActionCard(
                    icon: Icons.edit_note,
                    label: "Write today's thoughts",
                    onTap: () => context.push('/journal'),
                  )),
                ],
              ),
              const SizedBox(height: 24),
              Text("Today's Recommendation", style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 10),
              _EmptyStateCard(
                title: 'No Recommendations yet',
                subtitle: "We'll personalize suggestions as we learn more about you.",
              ),
              const SizedBox(height: 24),
              GestureDetector(
                onTap: () => context.push('/dashboard'),
                child: Text('Progress Summary', style: Theme.of(context).textTheme.headlineSmall),
              ),
              const SizedBox(height: 10),
              moodAsync.when(
                loading: () => _EmptyStateCard(title: 'Monthly Mood', subtitle: 'Loading...'),
                error: (_, __) => _EmptyStateCard(title: 'Monthly Mood', subtitle: 'Unable to load right now.'),
                data: (entries) {
                  if (entries.isEmpty) {
                    return _EmptyStateCard(title: 'Monthly Mood', subtitle: 'Chat a few times to see your trend here.');
                  }
                  return GestureDetector(
                    onTap: () => context.push('/dashboard'),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(color: c.surface, borderRadius: BorderRadius.circular(18)),
                      child: Row(
                        children: [
                          ...entries.reversed.take(7).toList().reversed.map((e) => Padding(
                                padding: const EdgeInsets.only(right: 6),
                                child: Container(
                                  width: 20, height: 20,
                                  decoration: BoxDecoration(color: EmotionStyle.colorFor(e.dominantEmotion), shape: BoxShape.circle),
                                ),
                              )),
                          const Spacer(),
                          Icon(Icons.arrow_forward_ios, size: 14, color: c.textMuted),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),
              GestureDetector(
                onTap: () => context.push('/blessings-jar'),
                child: _EmptyStateCard(title: 'Blessings Jar', subtitle: 'View your best moments'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _ActionCard({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).calmColors;
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: c.surface, borderRadius: BorderRadius.circular(18)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: c.accentStart),
            const SizedBox(height: 10),
            Text(label, style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ),
    );
  }
}

class _EmptyStateCard extends StatelessWidget {
  final String title, subtitle;
  const _EmptyStateCard({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).calmColors;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: c.surface, borderRadius: BorderRadius.circular(18)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}