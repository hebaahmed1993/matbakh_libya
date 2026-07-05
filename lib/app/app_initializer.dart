import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/storage/shared_preferences_service.dart';

class AppInitializer {
  const AppInitializer._();

  static Future<AppDependencies> initialize() async {
    WidgetsFlutterBinding.ensureInitialized();

    final preferences = await SharedPreferences.getInstance();

    return AppDependencies(
      sharedPreferencesService: SharedPreferencesService(preferences),
    );
  }
}

class AppDependencies {
  const AppDependencies({required this.sharedPreferencesService});

  final SharedPreferencesService sharedPreferencesService;
}
