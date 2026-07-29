import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../config/theme.dart';
import '../../config/theme_provider.dart';
import '../../config/providers.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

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
          tile(Icons.lock_outline, 'Privacy & Security'),
          tile(Icons.palette_outlined, 'Appearance',
              trailing: Switch(
                value: mode == ThemeMode.dark,
                onChanged: (_) => ref.read(themeModeProvider.notifier).toggle(),
              )),
          tile(Icons.language_outlined, 'Language'),
          tile(Icons.help_outline, 'Help & Support'),
          tile(Icons.info_outline, 'About Us'),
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