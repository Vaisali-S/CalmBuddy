import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../presentation/splash/splash_screen.dart';
import '../presentation/onboarding/onboarding_screen.dart';
import '../presentation/auth/signup_screen.dart';
import '../presentation/auth/login_screen.dart';
import '../presentation/ai_preferences/ai_preferences_screen.dart';
import '../presentation/home/home_screen.dart';
import '../presentation/chat/chat_screen.dart';
import '../presentation/dashboard/progress_dashboard_screen.dart';
import '../presentation/journal/emotional_journal_screen.dart';
import '../presentation/journal/journal_editor_screen.dart';
import '../presentation/conversation_history/conversation_history_screen.dart';
import '../presentation/notifications/notifications_screen.dart';
import '../presentation/blessings_jar/blessings_jar_screen.dart';
import '../presentation/profile/profile_screen.dart';
import '../presentation/settings/settings_screen.dart';
import '../presentation/shell/main_shell.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (c, s) => const SplashScreen()),
    GoRoute(path: '/onboarding', builder: (c, s) => const OnboardingScreen()),
    GoRoute(path: '/signup', builder: (c, s) => const SignUpScreen()),
    GoRoute(path: '/login', builder: (c, s) => const LoginScreen()),
    GoRoute(path: '/ai-preferences', builder: (c, s) => const AIPreferencesScreen()),
    GoRoute(path: '/home', builder: (c, s) => const MainShell()),
    GoRoute(path: '/chat', builder: (c, s) => const ChatScreen()),
    GoRoute(path: '/dashboard', builder: (c, s) => const ProgressDashboardScreen()),
    GoRoute(path: '/journal', builder: (c, s) => const EmotionalJournalScreen()),
    GoRoute(path: '/journal/new', builder: (c, s) => const JournalEditorScreen()),
    GoRoute(path: '/conversation-history', builder: (c, s) => const ConversationHistoryScreen()),
    GoRoute(path: '/notifications', builder: (c, s) => const NotificationsScreen()),
    GoRoute(path: '/blessings-jar', builder: (c, s) => const BlessingsJarScreen()),
    GoRoute(path: '/profile', builder: (c, s) => const ProfileScreen()),
    GoRoute(path: '/settings', builder: (c, s) => const SettingsScreen()),
  ],
);