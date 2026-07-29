import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'config/theme.dart';
import 'config/theme_provider.dart';
import 'config/routes.dart';

class CalmBuddyApp extends ConsumerWidget {
  const CalmBuddyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    return MaterialApp.router(
      title: 'CalmBuddy',
      debugShowCheckedModeBanner: false,
      theme: CalmBuddyTheme.light,
      darkTheme: CalmBuddyTheme.dark,
      themeMode: mode,
      routerConfig: appRouter,
    );
  }
}