import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/storage/shared_preferences_service.dart';


class LocalFavoritesDataSource {
  final SharedPreferencesService _sharedPrefsService;

  static const _favoritesKey = 'favorite_recipe_ids';

  LocalFavoritesDataSource(this._sharedPrefsService);

  // جلب البيانات وتحويلها إلى int
  List<int> getFavoriteRecipeIds() {
    final stringList = _sharedPrefsService.getStringList(_favoritesKey);
    return stringList.map((id) => int.parse(id)).toList();
  }

  // تحويل الـ int إلى نصوص وحفظها عبر الخدمة العامة
  Future<bool> saveFavoriteRecipeIds(List<int> ids) async {
    final stringList = ids.map((id) => id.toString()).toList();
    return await _sharedPrefsService.setStringList(_favoritesKey, stringList);
  }
}