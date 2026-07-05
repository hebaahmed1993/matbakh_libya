import 'package:flutter/material.dart';

import '../features/recipes/domain/entities/recipe.dart';
import '../features/recipes/domain/entities/recipe_category.dart';
import '../features/recipes/presentation/pages/recipe_details_page.dart';
import '../features/recipes/presentation/pages/recipes_by_category_page.dart';
import 'main_navigation.dart';

class AppRoutes {
  const AppRoutes._();

  static const home = '/';
  static const recipesByCategory = '/recipes-by-category';
  static const recipeDetails = '/recipe-details';
  static const String settings = '/settings';
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(
          builder: (_) => const MainNavigation(),
          settings: settings,
        );
      case recipesByCategory:
        return MaterialPageRoute(
          builder: (_) => RecipesByCategoryPage(
            category: settings.arguments! as RecipeCategory,
          ),
          settings: settings,
        );
      case recipeDetails:
        return MaterialPageRoute(
          builder: (_) => RecipeDetailsPage(
            recipe: settings.arguments! as Recipe,
          ),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (_) => const MainNavigation(),
          settings: settings,
        );
    }
  }
}
