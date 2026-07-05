import '../entities/recipe_category.dart';
import '../repositories/category_repository.dart';

class GetCategories {
  const GetCategories(this._repository);

  final CategoryRepository _repository;

  Future<List<RecipeCategory>> call() {
    return _repository.getCategories();
  }
}
