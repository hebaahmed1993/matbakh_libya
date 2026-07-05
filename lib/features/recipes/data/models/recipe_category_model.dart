import '../../domain/entities/recipe_category.dart';

class RecipeCategoryModel extends RecipeCategory {
  const RecipeCategoryModel({
    required super.id,
    required super.name,
    required super.description,
    required super.icon,
    required super.color,
  });

  factory RecipeCategoryModel.fromJson(Map<String, dynamic> json) {
    return RecipeCategoryModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      icon: json['icon'] as String,
      color: json['color'] as String,
    );
  }
}
