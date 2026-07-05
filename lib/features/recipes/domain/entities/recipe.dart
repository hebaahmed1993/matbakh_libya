class Recipe {
  const Recipe({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.durationMinutes,
    required this.servings,
    required this.difficulty,
    required this.imageUrl,
    required this.ingredients,
    required this.steps,
    this.isTodayPick = false,
  });

  final int id;
  final String title;
  final String category;
  final String description;
  final int durationMinutes;
  final int servings;
  final String difficulty;
  final String imageUrl;
  final List<String> ingredients;
  final List<String> steps;
  final bool isTodayPick;
}
