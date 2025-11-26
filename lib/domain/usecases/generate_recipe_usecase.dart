import 'package:uuid/uuid.dart';

import '../../data/models/ingredient.dart';
import '../../data/models/recipe.dart';

class GenerateRecipesUseCase {
  final _uuid = const Uuid();

  Future<List<Recipe>> call(List<Ingredient> ingredients) async {
    await Future.delayed(const Duration(seconds: 1));

    if (ingredients.isEmpty) return [];

    final names = ingredients.map((e) => e.name.toLowerCase()).toList();

    final List<Recipe> recipes = [];

    if (names.contains('rice') && names.contains('tomato')) {
      recipes.add(
        Recipe(
          id: _uuid.v4(),
          title: 'Tomato Rice',
          ingredients: ingredients,
          steps: [
            'Cook rice.',
            'Prepare tomato-onion masala.',
            'Mix rice with masala and serve.'
          ],
          cuisineTag: 'Indian',
          estimatedTimeMinutes: 25,
        ),
      );
    }

    // Default recipe
    recipes.add(
      Recipe(
        id: _uuid.v4(),
        title: 'Mixed Veg Curry',
        ingredients: ingredients,
        steps: [
          'Chop all vegetables.',
          'Saute onion and tomato.',
          'Add spices and vegetables.',
          'Cook until soft and serve.'
        ],
        cuisineTag: 'Indian',
        estimatedTimeMinutes: 20,
      ),
    );

    return recipes;
  }
}
