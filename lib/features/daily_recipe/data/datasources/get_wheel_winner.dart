


import 'dart:math';
import '../../../recipes/domain/entities/recipe.dart';

class GetWheelWinner {
  const GetWheelWinner();

  int call(List<Recipe> wheelRecipes) {
    if (wheelRecipes.isEmpty) return 0;
    return Random().nextInt(wheelRecipes.length);
  }
}