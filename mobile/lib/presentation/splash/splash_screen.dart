import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/widgets/glow_orb.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1400), () {
      if (!mounted) return;
      final isLoggedIn = FirebaseAuth.instance.currentUser != null;
      context.go(isLoggedIn ? '/home' : '/onboarding');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const GlowOrb(size: 88),
            const SizedBox(height: 24),
            Text('CalmBuddy', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 6),
            Text('Write. Release. Reset.', style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}