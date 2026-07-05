import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app/matbakh_libya_app.dart';


import 'app/app_initializer.dart';
import 'di/app_services_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final dependencies = await AppInitializer.initialize();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesServiceProvider.overrideWithValue(
          dependencies.sharedPreferencesService,
        ),
      ],
      child: const MatbakhLibyaApp(),
    ),
  );
}