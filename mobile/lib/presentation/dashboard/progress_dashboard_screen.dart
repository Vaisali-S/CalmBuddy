import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../config/theme.dart';
import '../../config/providers.dart';
import '../../data/models/mood_entry.dart';
import '../../core/utils/emotion_style.dart';

class ProgressDashboardScreen extends ConsumerWidget {
  const ProgressDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timelineAsync = ref.watch(moodTimelineProvider);
    final c = Theme.of(context).calmColors;

    return Scaffold(
      appBar: AppBar(title: const Text('Progress Dashboard')),
      body: timelineAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Could not load your progress', style: Theme.of(context).textTheme.bodyMedium)),
        data: (entries) {
          if (entries.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Text(
                  "Chat or journal a few times and your mood trend will appear here.",
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            );
          }
          final streak = _computeStreak(entries);
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: _StatCard(label: 'Day Streak', value: '$streak', icon: Icons.local_fire_department)),
                    const SizedBox(width: 12),
                    Expanded(child: _StatCard(label: 'Check-ins', value: '${entries.fold<int>(0, (s, e) => s + e.count)}', icon: Icons.forum_outlined)),
                  ],
                ),
                const SizedBox(height: 24),
                Text('Monthly Mood', style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 12),
                Container(
                  height: 220,
                  padding: const EdgeInsets.fromLTRB(8, 20, 20, 8),
                  decoration: BoxDecoration(color: c.surface, borderRadius: BorderRadius.circular(20)),
                  child: LineChart(
                    LineChartData(
                      minY: -2, maxY: 2,
                      gridData: const FlGridData(show: false),
                      borderData: FlBorderData(show: false),
                      titlesData: const FlTitlesData(
                        topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      ),
                      lineBarsData: [
                        LineChartBarData(
                          spots: [
                            for (int i = 0; i < entries.length; i++)
                              FlSpot(i.toDouble(), entries[i].avgScore),
                          ],
                          isCurved: true,
                          gradient: AppGradients.accent(c),
                          barWidth: 3,
                          dotData: const FlDotData(show: false),
                          belowBarData: BarAreaData(
                            show: true,
                            gradient: LinearGradient(
                              colors: [c.accentStart.withValues(alpha: 0.2), c.accentStart.withValues(alpha: 0)],
                              begin: Alignment.topCenter, end: Alignment.bottomCenter,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text('Recent Days', style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8, runSpacing: 8,
                  children: entries.reversed.take(21).map((e) => _DayDot(entry: e)).toList(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  int _computeStreak(List<MoodEntry> entries) {
    final dates = entries.map((e) => DateTime(e.date.year, e.date.month, e.date.day)).toSet();
    int streak = 0;
    var day = DateTime.now();
    day = DateTime(day.year, day.month, day.day);
    while (dates.contains(day)) {
      streak++;
      day = day.subtract(const Duration(days: 1));
    }
    return streak;
  }
}

class _StatCard extends StatelessWidget {
  final String label, value;
  final IconData icon;
  const _StatCard({required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).calmColors;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: c.surface, borderRadius: BorderRadius.circular(18)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: c.accentStart),
          const SizedBox(height: 8),
          Text(value, style: Theme.of(context).textTheme.headlineSmall),
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _DayDot extends StatelessWidget {
  final MoodEntry entry;
  const _DayDot({required this.entry});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: '${entry.date.month}/${entry.date.day} — ${entry.dominantEmotion}',
      child: Container(
        width: 34, height: 34,
        decoration: BoxDecoration(
          color: EmotionStyle.colorFor(entry.dominantEmotion),
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
