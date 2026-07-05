import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/recipe_category_model.dart';

class LocalCategoryDataSource {
  const LocalCategoryDataSource(this._assetBundle);

  final AssetBundle _assetBundle;

  Future<List<RecipeCategoryModel>> getCategories() async {
    final jsonString = await _assetBundle.loadString('assets/data/categories.json');
    final jsonList = jsonDecode(jsonString) as List<dynamic>;

    return jsonList
        .map((json) => RecipeCategoryModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
