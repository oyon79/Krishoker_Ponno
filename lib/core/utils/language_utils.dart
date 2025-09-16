// core/utils/language_utils.dart
import 'package:flutter/material.dart';

class LanguageUtils {
  static const Map<String, String> languageCodes = {
    'বাংলা': 'bn_BD',
    'English': 'en_US',
    'हिंदी': 'hi_IN',
  };

  static String getLanguageCode(String languageName) {
    return languageCodes[languageName] ?? 'bn_BD';
  }

  static String getLanguageName(String code) {
    return languageCodes.entries
        .firstWhere((entry) => entry.value == code, orElse: () => MapEntry('বাংলা', 'bn_BD'))
        .key;
  }

  static List<String> getAvailableLanguages() {
    return languageCodes.keys.toList();
  }

  static Locale getLocale(String languageCode) {
    switch (languageCode) {
      case 'bn_BD':
        return Locale('bn', 'BD');
      case 'hi_IN':
        return Locale('hi', 'IN');
      case 'en_US':
      default:
        return Locale('en', 'US');
    }
  }
}