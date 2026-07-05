import '../../domain/entities/recipe_category.dart';
import '../../domain/repositories/category_repository.dart';
import '../datasources/local_category_data_source.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  const CategoryRepositoryImpl(this._localDataSource);

  final LocalCategoryDataSource _localDataSource;

  @override
  Future<List<RecipeCategory>> getCategories() {
    return _localDataSource.getCategories();
  }
}
