

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';

final localeProvider = StateNotifierProvider<LocaleNotifier, Locale>((ref) {
  return LocaleNotifier();
});

class LocaleNotifier extends StateNotifier<Locale> {
  LocaleNotifier() : super(const Locale('ar')) { // اللغة الافتراضية العربية
    _loadLocale();
  }

  // تحميل اللغة المحفوظة
  Future<void> _loadLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final langCode = prefs.getString('languageCode') ?? 'ar';
    state = Locale(langCode);
  }

  // تبديل اللغة بين العربية والإنجليزية
  Future<void> toggleLocale() async {
    final prefs = await SharedPreferences.getInstance();
    if (state.languageCode == 'ar') {
      state = const Locale('en');
      await prefs.setString('languageCode', 'en');
    } else {
      state = const Locale('ar');
      await prefs.setString('languageCode', 'ar');
    }
  }
}