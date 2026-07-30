import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../config/theme.dart';
import '../../config/theme_provider.dart';
import '../../config/providers.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  void _showInfoSheet(BuildContext context, String title, String body) {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 12),
            Text(body),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = Theme.of(context).calmColors;
    final mode = ref.watch(themeModeProvider);

    Widget tile(IconData icon, String label, {Widget? trailing, VoidCallback? onTap}) => ListTile(
          leading: Icon(icon, color: c.accentStart),
          title: Text(label),
          trailing: trailing ?? const Icon(Icons.chevron_right, size: 18),
          onTap: onTap,
        );

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 12),
        children: [
          tile(Icons.person_outline, 'Account', onTap: () => context.push('/profile')),
          tile(Icons.notifications_outlined, 'Notifications', onTap: () => context.push('/notifications')),
          tile(
            Icons.lock_outline,
            'Privacy & Security',
            onTap: () => _showInfoSheet(
              context,
              'Privacy & Security',
              'Your conversations and journal entries are private and only visible to you. CalmBuddy does not share your data with third parties.',
            ),
          ),
          tile(
            Icons.palette_outlined,
            'Appearance',
            trailing: Switch(
              value: mode == ThemeMode.dark,
              onChanged: (_) => ref.read(themeModeProvider.notifier).toggle(),
            ),
          ),
          tile(
            Icons.language_outlined,
            'Language',
            onTap: () => _showInfoSheet(context, 'Language', 'English (default). More languages coming soon.'),
          ),
          tile(
            Icons.help_outline,
            'Help & Support',
            onTap: () => _showInfoSheet(context, 'Help & Support', 'Reach us at support@calmbuddy.app for any questions or issues.'),
          ),
          tile(
            Icons.info_outline,
            'About Us',
            onTap: () => _showInfoSheet(
              context,
              'About CalmBuddy',
              'CalmBuddy v1.0 - an AI companion for continuous emotional wellbeing, built for early-career professionals.',
            ),
          ),
          const Divider(),
          ListTile(
            leading: Icon(Icons.logout, color: Theme.of(context).colorScheme.error),
            title: Text('Log Out', style: TextStyle(color: Theme.of(context).colorScheme.error)),
            onTap: () async {
              await ref.read(authServiceProvider).signOut();
              if (context.mounted) context.go('/login');
            },
          ),
        ],
      ),
    );
  }
}
