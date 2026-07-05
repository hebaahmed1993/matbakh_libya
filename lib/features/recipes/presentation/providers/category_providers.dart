import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/local_category_data_source.dart';
import '../../data/repositories/category_repository_impl.dart';
import '../../domain/entities/recipe_category.dart';
import '../../domain/repositories/category_repository.dart';
import '../../domain/usecases/get_categories.dart';

final localCategoryDataSourceProvider = Provider<LocalCategoryDataSource>((ref) {
  return LocalCategoryDataSource(rootBundle);
});

final categoryRepositoryProvider = Provider<CategoryRepository>((ref) {
  return CategoryRepositoryImpl(ref.watch(localCategoryDataSourceProvider));
});

final getCategoriesProvider = Provider<GetCategories>((ref) {
  return GetCategories(ref.watch(categoryRepositoryProvider));
});

final categoriesFutureProvider = FutureProvider<List<RecipeCategory>>((ref) {
  return ref.watch(getCategoriesProvider).call();
});
