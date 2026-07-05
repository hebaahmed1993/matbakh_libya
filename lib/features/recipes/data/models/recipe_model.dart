import '../../domain/entities/recipe.dart';

class RecipeModel extends Recipe {
  const RecipeModel({
    required super.id,
    required super.title,
    required super.category,
    required super.description,
    required super.durationMinutes,
    required super.servings,
    required super.difficulty,
    required super.imageUrl,
    required super.ingredients,
    required super.steps,
    super.isTodayPick,
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json) {
    return RecipeModel(
      id: json['id'] as int,
      title: json['title'] as String,
      category: json['category'] as String,
      description: json['description'] as String,
      durationMinutes: json['durationMinutes'] as int,
      servings: json['servings'] as int,
      difficulty: json['difficulty'] as String,
      imageUrl: json['imageUrl'] as String,
      ingredients: List<String>.from(json['ingredients'] as List<dynamic>),
      steps: List<String>.from(json['steps'] as List<dynamic>),
      isTodayPick: json['isTodayPick'] as bool? ?? false,
    );
  }
}
