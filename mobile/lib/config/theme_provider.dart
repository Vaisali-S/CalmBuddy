import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'startup_status.dart';

class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  static const _boxName = 'settings';
  static const _key = 'theme_mode';

  ThemeModeNotifier() : super(ThemeMode.light) {
    _load();
  }

  void _load() {
    if (!AppStartupStatus.hiveReady || !Hive.isBoxOpen(_boxName)) return;
    try {
      final box = Hive.box(_boxName);
      final saved = box.get(_key, defaultValue: 'light');
      state = saved == 'dark' ? ThemeMode.dark : ThemeMode.light;
    } catch (_) {
      state = ThemeMode.light;
    }
  }

  void toggle() {
    state = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    if (!AppStartupStatus.hiveReady || !Hive.isBoxOpen(_boxName)) return;
    Hive.box(_boxName).put(_key, state == ThemeMode.dark ? 'dark' : 'light');
  }
}

final themeModeProvider =
    StateNotifierProvider<ThemeModeNotifier, ThemeMode>((ref) => ThemeModeNotifier());
