import '../../domain/entities/recipe.dart';
import '../../domain/repositories/recipe_repository.dart';
import '../datasources/local_recipe_data_source.dart';

class RecipeRepositoryImpl implements RecipeRepository {
  const RecipeRepositoryImpl(this._localDataSource);

  final LocalRecipeDataSource _localDataSource;

  @override
  Future<List<Recipe>> getRecipes() => _localDataSource.getRecipes();
}
