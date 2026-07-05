import '../repositories/favorites_repository.dart';

class GetFavoriteRecipeIds {
  const GetFavoriteRecipeIds(this._repository);

  final FavoritesRepository _repository;

  Set<int> call() {
    return _repository.getFavoriteRecipeIds();
  }
}