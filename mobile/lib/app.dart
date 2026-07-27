import 'package:flutter/material.dart';
import 'config/theme.dart';
import 'config/routes.dart';

class CalmBuddyApp extends StatelessWidget {
  const CalmBuddyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'CalmBuddy',
      debugShowCheckedModeBanner: false,
      theme: CalmBuddyTheme.light,
      routerConfig: appRouter,
    );
  }
}