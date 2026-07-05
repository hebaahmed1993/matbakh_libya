import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/local_recipe_data_source.dart';
import '../../data/repositories/recipe_repository_impl.dart';
import '../../domain/entities/recipe.dart';
import '../../domain/repositories/recipe_repository.dart';
import '../../domain/usecases/get_recipes.dart';

final localRecipeDataSourceProvider = Provider<LocalRecipeDataSource>((ref) {
  return LocalRecipeDataSource(rootBundle);
});

final recipeRepositoryProvider = Provider<RecipeRepository>((ref) {
  return RecipeRepositoryImpl(ref.watch(localRecipeDataSourceProvider));
});

final getRecipesProvider = Provider<GetRecipes>((ref) {
  return GetRecipes(ref.watch(recipeRepositoryProvider));
});

final recipesProvider = FutureProvider<List<Recipe>>((ref) {
  return ref.watch(getRecipesProvider).call();
});

final todayRecipeProvider = FutureProvider<Recipe>((ref) async {
  final recipes = await ref.watch(recipesProvider.future);
  return recipes.firstWhere((recipe) => recipe.isTodayPick, orElse: () => recipes.first);
});
