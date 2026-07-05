

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/storage/shared_preferences_service.dart';


// 1. خدمة الـ SharedPreferences
final sharedPreferencesServiceProvider = Provider<SharedPreferencesService>((ref) {
  throw UnimplementedError('SharedPreferencesService must be initialized');
});

// // 2. خدمة الـ API (إذا أضفتها مستقبلاً)
// final apiServiceProvider = Provider<ApiService>((ref) {
//   return ApiService();
// });
//
// // 3. خدمة قاعدة البيانات المحلية
// final localDatabaseServiceProvider = Provider<LocalDatabaseService>((ref) {
//   return LocalDatabaseService();
// });
