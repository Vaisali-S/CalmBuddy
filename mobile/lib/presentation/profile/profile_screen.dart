import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../config/theme.dart';
import '../../config/providers.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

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
                backgroundColor: c.accentStart.withOpacity(0.15),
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
              TextButton(onPressed: () {}, child: const Text('Edit')),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            decoration: BoxDecoration(color: c.surface, borderRadius: BorderRadius.circular(18)),
            child: Column(
              children: [
                tile(Icons.timeline, 'Your Activity', () => context.push('/dashboard')),
                tile(Icons.favorite_border, 'Favourites', () {}),
                tile(Icons.tune, 'AI Preferences', () => context.push('/ai-preferences')),
                tile(Icons.security_outlined, 'Device Permissions', () {}),
                tile(Icons.settings_outlined, 'Settings', () => context.push('/settings')),
              ],
            ),
          ),
          const SizedBox(height: 20),
          TextButton(onPressed: () {}, child: const Text('+ Add account')),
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