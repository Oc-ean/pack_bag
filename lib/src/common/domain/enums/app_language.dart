import 'package:flutter/material.dart';

enum AppLanguage {
  arabic('ar'),
  english('en'),
  french('fr'),
  spanish('es'),
  portuguese('pt');

  final String shortCode;

  const AppLanguage(this.shortCode);
}

String getLanguageName(AppLanguage language) {
  switch (language) {
    case AppLanguage.arabic:
      return 'Arabic';
    case AppLanguage.english:
      return 'English';
    case AppLanguage.french:
      return 'French';
    case AppLanguage.spanish:
      return 'Spanish';
    case AppLanguage.portuguese:
      return 'Portuguese';
  }
}

typedef CurrentAppLanguage = ({Locale? locale, AppLanguage? appLanguage});
