import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pack_bag/src/common/common.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CurrentAppThemeNotifier extends Notifier<CurrentAppTheme> {
  @override
  CurrentAppTheme build() {
    _loadCurrentAppTheme();
    _listenToSystemBrightness();
    return CurrentAppTheme.system;
  }

  Future<void> _loadCurrentAppTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final themeName = prefs.getString(themeNameKey) ?? 'system';

    final theme = switch (themeName) {
      darkMode => CurrentAppTheme.dark,
      lightMode => CurrentAppTheme.light,
      _ => CurrentAppTheme.system,
    };

    if (state != theme) {
      state = theme;
    }
  }

  Future<void> updateCurrentAppTheme(String themeName) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(themeNameKey, themeName);
    await _loadCurrentAppTheme();
  }

  void _listenToSystemBrightness() {
    WidgetsBinding.instance.platformDispatcher.onPlatformBrightnessChanged =
        () {
      if (state == CurrentAppTheme.system) {
        state = CurrentAppTheme.system;
      }
    };
  }
}

final currentAppThemeProvider =
    NotifierProvider<CurrentAppThemeNotifier, CurrentAppTheme>(
  CurrentAppThemeNotifier.new,
);

// For system brightness tracking, use a simple provider with state
class SystemBrightnessNotifier extends Notifier<Brightness> {
  @override
  Brightness build() {
    final initialBrightness =
        WidgetsBinding.instance.platformDispatcher.platformBrightness;

    WidgetsBinding.instance.platformDispatcher.onPlatformBrightnessChanged =
        () {
      final newBrightness =
          WidgetsBinding.instance.platformDispatcher.platformBrightness;
      state = newBrightness;
    };

    return initialBrightness;
  }
}

final systemBrightnessProvider =
    NotifierProvider<SystemBrightnessNotifier, Brightness>(
  SystemBrightnessNotifier.new,
);

final currentThemeDataProvider = Provider<ThemeData>((ref) {
  final currentAppTheme = ref.watch(currentAppThemeProvider);
  final platformBrightness = ref.watch(systemBrightnessProvider);

  final effectiveThemeMode = switch (currentAppTheme) {
    CurrentAppTheme.system =>
      platformBrightness == Brightness.dark ? ThemeMode.dark : ThemeMode.light,
    CurrentAppTheme.light => ThemeMode.light,
    CurrentAppTheme.dark => ThemeMode.dark,
  };

  return effectiveThemeMode == ThemeMode.dark ? darkTheme : lightTheme;
});
