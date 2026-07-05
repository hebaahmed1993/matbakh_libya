import '../../domain/repositories/favorites_repository.dart';
import '../datasources/local_favorites_data_source.dart';
class FavoritesRepositoryImpl implements FavoritesRepository {
  const FavoritesRepositoryImpl(this._localDataSource);

  final LocalFavoritesDataSource _localDataSource;

  @override
  Set<int> getFavoriteRecipeIds() {
    // تحويل الـ List القادمة من الـ DataSource إلى Set
    return _localDataSource.getFavoriteRecipeIds().toSet();
  }

  @override
  Future<void> saveFavoriteRecipeIds(Set<int> recipeIds) {
    // تحويل الـ Set إلى List لتتوافق مع الـ DataSource
    return _localDataSource.saveFavoriteRecipeIds(recipeIds.toList());
  }
}