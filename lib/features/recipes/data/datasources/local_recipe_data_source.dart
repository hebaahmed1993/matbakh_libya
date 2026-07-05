import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/recipe_model.dart';

class LocalRecipeDataSource {
  const LocalRecipeDataSource(this._assetBundle);

  final AssetBundle _assetBundle;

  Future<List<RecipeModel>> getRecipes() async {
    final jsonString = await _assetBundle.loadString('assets/data/recipes.json');
    final jsonList = jsonDecode(jsonString) as List<dynamic>;

    return jsonList.map((json) => RecipeModel.fromJson(json as Map<String, dynamic>)).toList();
  }
}
