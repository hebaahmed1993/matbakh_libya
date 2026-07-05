import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../di/app_services_provider.dart';
import '../../../recipes/domain/entities/recipe.dart';
import '../../../recipes/presentation/providers/recipe_providers.dart';
import '../../data/datasources/local_favorites_data_source.dart';
import '../../data/repositories/favorites_repository_impl.dart';
import '../../domain/repositories/favorites_repository.dart';
import '../../domain/usecases/get_favorite_recipe_ids.dart';
import '../../domain/usecases/save_favorite_recipe_ids.dart';


final localFavoritesDataSourceProvider = Provider<LocalFavoritesDataSource>((ref) {
  return LocalFavoritesDataSource(ref.watch(sharedPreferencesServiceProvider));
});

final favoritesRepositoryProvider = Provider<FavoritesRepository>((ref) {
  return FavoritesRepositoryImpl(ref.watch(localFavoritesDataSourceProvider));
});

final getFavoriteRecipeIdsProvider = Provider<GetFavoriteRecipeIds>((ref) {
  return GetFavoriteRecipeIds(ref.watch(favoritesRepositoryProvider));
});

final saveFavoriteRecipeIdsProvider = Provider<SaveFavoriteRecipeIds>((ref) {
  return SaveFavoriteRecipeIds(ref.watch(favoritesRepositoryProvider));
});

// تحويل النوع هنا إلى Set<int>
final favoriteIdsProvider = NotifierProvider<FavoriteIdsNotifier, Set<int>>(
  FavoriteIdsNotifier.new,
);

class FavoriteIdsNotifier extends Notifier<Set<int>> {
  @override
  Set<int> build() {
    return ref.watch(getFavoriteRecipeIdsProvider).call();
  }

  Future<void> toggle(int recipeId) async {
    final updatedIds = state.contains(recipeId)
        ? ({...state}..remove(recipeId))
        : {...state, recipeId};

    state = updatedIds;
    await ref.read(saveFavoriteRecipeIdsProvider).call(updatedIds);
  }

  bool contains(int recipeId) {
    return state.contains(recipeId);
  }
}

final favoriteRecipesProvider = FutureProvider<List<Recipe>>((ref) async {
  final favoriteIds = ref.watch(favoriteIdsProvider);
  final recipes = await ref.watch(recipesProvider.future);

  // الفلترة تتم الآن بمقارنة أرقام int
  return recipes.where((recipe) => favoriteIds.contains(recipe.id)).toList();
});