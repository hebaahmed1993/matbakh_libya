import 'package:flutter/material.dart';

import '../../../../app/app_routes.dart';
import '../../domain/entities/recipe_category.dart';

class RecipeCategoryCard extends StatelessWidget {
  const RecipeCategoryCard({super.key, required this.category});

  final RecipeCategory category;

  @override
  Widget build(BuildContext context) {
    final color = _parseColor(category.color);

    return Card(
      child: ListTile(
        onTap: () {
          Navigator.of(context).pushNamed(
            AppRoutes.recipesByCategory,
            arguments: category,
          );
        },
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.14),
          foregroundColor: color,
          child: Icon(_parseIcon(category.icon)),
        ),
        title: Text(
          category.name,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(category.description),
        ),
        trailing: const Icon(Icons.chevron_left),
      ),
    );
  }

  Color _parseColor(String hexColor) {
    final cleanHex = hexColor.replaceFirst('#', '');
    return Color(int.parse('FF$cleanHex', radix: 16));
  }

  IconData _parseIcon(String iconName) {
    return switch (iconName) {
      'soup_kitchen' => Icons.soup_kitchen_outlined,
      'bakery_dining' => Icons.bakery_dining_outlined,
      'restaurant_menu' => Icons.restaurant_menu_outlined,
      'cake' => Icons.cake_outlined,
      'schedule' => Icons.schedule_outlined,
      'local_cafe' => Icons.local_cafe_outlined,
      _ => Icons.restaurant_outlined,
    };
  }
}


