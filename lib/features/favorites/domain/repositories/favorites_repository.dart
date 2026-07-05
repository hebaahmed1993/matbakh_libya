abstract class FavoritesRepository {
  Set<int> getFavoriteRecipeIds();
  Future<void> saveFavoriteRecipeIds(Set<int> recipeIds);
}
