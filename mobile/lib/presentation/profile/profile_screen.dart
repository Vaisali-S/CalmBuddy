import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../config/theme.dart';
import '../../config/providers.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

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
    final user = ref.watch(authServiceProvider).currentUser;

    Widget tile(IconData icon, String label, VoidCallback onTap) => ListTile(
          leading: Icon(icon, color: c.accentStart),
          title: Text(label),
          trailing: const Icon(Icons.chevron_right, size: 18),
          onTap: onTap,
        );

    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundColor: c.accentStart.withValues(alpha: 0.15),
                child: Text(
                  (user?.displayName?.isNotEmpty == true ? user!.displayName![0] : 'A').toUpperCase(),
                  style: TextStyle(fontSize: 24, color: c.accentStart, fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user?.displayName ?? 'CalmBuddy User', style: Theme.of(context).textTheme.headlineSmall),
                    Text(user?.email ?? '', style: Theme.of(context).textTheme.bodyMedium),
                  ],
                ),
              ),
              TextButton(onPressed: () => context.push('/ai-preferences'), child: const Text('Edit')),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            decoration: BoxDecoration(color: c.surface, borderRadius: BorderRadius.circular(18)),
            child: Column(
              children: [
                tile(Icons.timeline, 'Your Activity', () => context.push('/dashboard')),
                tile(Icons.favorite_border, 'Favourites', () => context.push('/blessings-jar')),
                tile(Icons.tune, 'AI Preferences', () => context.push('/ai-preferences')),
                tile(
                  Icons.security_outlined,
                  'Device Permissions',
                  () => _showInfoSheet(
                    context,
                    'Device Permissions',
                    'CalmBuddy works without special device permissions. Notification preferences can be adjusted from Settings.',
                  ),
                ),
                tile(Icons.settings_outlined, 'Settings', () => context.push('/settings')),
              ],
            ),
          ),
          const SizedBox(height: 20),
          TextButton(
            onPressed: () => _showInfoSheet(
              context,
              'Add account',
              'Sign out first, then sign in with another account.',
            ),
            child: const Text('+ Add account'),
          ),
          TextButton(
            onPressed: () async {
              await ref.read(authServiceProvider).signOut();
              if (context.mounted) context.go('/login');
            },
            child: Text('Log Out', style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ),
        ],
      ),
    );
  }
}
