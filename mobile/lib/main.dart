import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:firebase_core/firebase_core.dart';
import 'app.dart';
import 'config/startup_status.dart';
import 'firebase_options.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  FlutterError.onError = (details) {
    FlutterError.presentError(details);
  };
  ErrorWidget.builder = (details) => const Material(
        color: Color(0xFFFBF9F6),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'CalmBuddy hit a display problem. Please restart the app.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFF2D2A3D), fontSize: 16),
            ),
          ),
        ),
      );

  await _initializeApp();

  runApp(const ProviderScope(child: CalmBuddyApp()));
}

Future<void> _initializeApp() async {
  try {
    await dotenv.load(fileName: '.env', isOptional: true);
  } catch (error, stackTrace) {
    AppStartupStatus.recordError('Environment configuration could not be loaded.', error, stackTrace);
  }

  try {
    await Hive.initFlutter();
    await Future.wait([
      Hive.openBox('settings'),
      Hive.openBox('user_prefs'),
    ]);
    AppStartupStatus.hiveReady = true;
  } catch (error, stackTrace) {
    AppStartupStatus.recordError('Local storage is unavailable.', error, stackTrace);
  }

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    AppStartupStatus.firebaseReady = true;
  } catch (error, stackTrace) {
    AppStartupStatus.recordError('Firebase is not configured for this platform.', error, stackTrace);
  }
}
