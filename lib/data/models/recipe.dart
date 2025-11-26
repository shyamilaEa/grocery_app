import 'ingredient.dart';

class Recipe {
  final String id;
  final String title;
  final List<Ingredient> ingredients;
  final List<String> steps;
  final String cuisineTag;
  final int estimatedTimeMinutes;

  Recipe({
    required this.id,
    required this.title,
    required this.ingredients,
    required this.steps,
    required this.cuisineTag,
    required this.estimatedTimeMinutes,
  });
}
