import '../entities/recipe.dart';
import '../repositories/recipe_repository.dart';

class GetRecipes {
  const GetRecipes(this._repository);

  final RecipeRepository _repository;

  Future<List<Recipe>> call() => _repository.getRecipes();
}
