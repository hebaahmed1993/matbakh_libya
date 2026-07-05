import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../di/app_services_provider.dart';

final themeModeProvider = StateNotifierProvider<ThemeModeNotifier, ThemeMode>((ref) {
  return ThemeModeNotifier(ref);
});

class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  final Ref _ref;


  ThemeModeNotifier(this._ref) : super(ThemeMode.light) {
    _loadTheme();
  }


  void _loadTheme() {

    final prefsService = _ref.read(sharedPreferencesServiceProvider);


    final isDark = prefsService.getBool('isDarkMode') ?? false;

    state = isDark ? ThemeMode.dark : ThemeMode.light;
  }


  Future<void> toggleTheme() async {
    final prefsService = _ref.read(sharedPreferencesServiceProvider);

    if (state == ThemeMode.light) {
      state = ThemeMode.dark;
      await prefsService.setBool('isDarkMode', true);
    } else {
      state = ThemeMode.light;
      await prefsService.setBool('isDarkMode', false);
    }
  }
}