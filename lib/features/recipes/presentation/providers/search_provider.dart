

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'recipe_providers.dart';
import '../../domain/entities/recipe.dart';

// بروفايدر نص البحث
final homeSearchQueryProvider = StateProvider<String>((ref) => '');

// بروفايدر تصفية الوصفات الفوري
final homeFilteredRecipesProvider = Provider<AsyncValue<List<Recipe>>>((ref) {
  final searchQuery = ref.watch(homeSearchQueryProvider).toLowerCase();
  final recipesAsync = ref.watch(recipesProvider); // البروفايدر الجالب لكل الوصفات

  return recipesAsync.whenData((recipes) {
    if (searchQuery.isEmpty) return const [];

    return recipes.where((recipe) {
      final matchesTitle = recipe.title.toLowerCase().contains(searchQuery);
      final matchesDescription = recipe.description.toLowerCase().contains(searchQuery);
      final matchesIngredients = recipe.ingredients.any((ing) => ing.toLowerCase().contains(searchQuery));

      return matchesTitle || matchesDescription || matchesIngredients;
    }).toList();
  });
});