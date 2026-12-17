import 'package:flutter/material.dart';

/// Centralized EasyLocalization configuration for the application.
class AppLocalization {
  AppLocalization._();

  static const String translationsPath = 'assets/translations';

  static const Locale englishLocale = Locale('en');
  static const Locale banglaLocale = Locale('bn');

  static const Locale fallbackLocale = englishLocale;

  static const List<Locale> supportedLocales = [
    englishLocale,
    banglaLocale,
  ];
}
