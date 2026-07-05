import '../entities/recipe_category.dart';

abstract class CategoryRepository {
  Future<List<RecipeCategory>> getCategories();
}
