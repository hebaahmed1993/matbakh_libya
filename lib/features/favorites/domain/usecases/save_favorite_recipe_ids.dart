import '../repositories/favorites_repository.dart';

class SaveFavoriteRecipeIds {
  const SaveFavoriteRecipeIds(this._repository);

  final FavoritesRepository _repository;

  Future<void> call(Set<int> recipeIds) {
    return _repository.saveFavoriteRecipeIds(recipeIds);
  }
}