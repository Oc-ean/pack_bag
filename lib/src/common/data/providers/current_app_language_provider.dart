import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pack_bag/src/common/common.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CurrentAppLanguageNotifier extends Notifier<CurrentAppLanguage> {
  @override
  CurrentAppLanguage build() {
    _initialize();
    return (
      locale: const Locale('en'),
      appLanguage: AppLanguage.english,
    );
  }

  Future<void> _initialize() async {
    final prefs = await SharedPreferences.getInstance();
    final savedLanguageCode = prefs.getString('app_language');

    if (savedLanguageCode != null) {
      // If we have a saved language, use it
      final savedLanguage = AppLanguage.values.firstWhere(
        (lang) => lang.shortCode == savedLanguageCode,
        orElse: () => AppLanguage.english,
      );
      final locale = Locale(savedLanguage.shortCode);
      state = (locale: locale, appLanguage: savedLanguage);
    } else {
      final systemLocale = PlatformDispatcher.instance.locale;
      final supportedLocales = [
        const Locale('en'),
        const Locale('fr'),
        const Locale('es'),
        const Locale('ar'),
        const Locale('pt'),
      ];

      Locale locale = systemLocale;
      if (!supportedLocales.any(
          (supported) => supported.languageCode == systemLocale.languageCode)) {
        locale = const Locale('en');
      }

      final appLanguage = _mapLocaleToAppLanguage(locale);
      state = (locale: locale, appLanguage: appLanguage);
    }
  }

  Future<void> changeLanguage(AppLanguage appLanguage) async {
    final locale = Locale(appLanguage.shortCode);
    state = (locale: locale, appLanguage: appLanguage);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('app_language', appLanguage.shortCode);
  }

  AppLanguage _mapLocaleToAppLanguage(Locale locale) {
    switch (locale.languageCode) {
      case 'ar':
        return AppLanguage.arabic;
      case 'en':
        return AppLanguage.english;
      case 'es':
        return AppLanguage.spanish;
      case 'fr':
        return AppLanguage.french;
      case 'pt':
        return AppLanguage.portuguese;
      default:
        return AppLanguage.english;
    }
  }
}

final currentAppLanguageProvider =
    NotifierProvider<CurrentAppLanguageNotifier, CurrentAppLanguage>(
  CurrentAppLanguageNotifier.new,
);

final currentLocaleProvider = Provider<Locale>((ref) {
  final languageState = ref.watch(currentAppLanguageProvider);
  return languageState.locale ?? const Locale('en');
});

final currentAppLanguageEnumProvider = Provider<AppLanguage>((ref) {
  final languageState = ref.watch(currentAppLanguageProvider);
  return languageState.appLanguage ?? AppLanguage.english;
});
