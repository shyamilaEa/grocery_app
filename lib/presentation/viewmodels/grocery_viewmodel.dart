import 'package:flutter/foundation.dart';

import '../../data/models/raw_text.dart';
import '../../data/models/ingredient.dart';
import '../../data/models/recipe.dart';
import '../../domain/usecases/generate_recipe_usecase.dart';
import '../../domain/usecases/parse_ingredient_usecase.dart';
import '../../domain/usecases/run_ocr_usecase.dart';
import '../../data/local/secure_storage_service.dart';

class GroceryViewModel extends ChangeNotifier {
  final RunOcrUseCase runOcrUseCase;
  final ParseIngredientsUseCase parseIngredientsUseCase;
  final GenerateRecipesUseCase generateRecipesUseCase;

  GroceryViewModel({
    required this.runOcrUseCase,
    required this.parseIngredientsUseCase,
    required this.generateRecipesUseCase,
  });

  RawText? rawText;
  List<Ingredient> ingredients = [];
  List<Recipe> recipes = [];
  bool isLoading = false;
  String? error;

  Future<void> processImage(String path) async {
    try {
      isLoading = true;
      notifyListeners();

      rawText = await runOcrUseCase(path);
      ingredients = await parseIngredientsUseCase(rawText!.text);
      await SecureStorageService.saveScan(
        rawText!.id,
        rawText!.text,
      );
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> generateRecipes() async {
    try {
      isLoading = true;
      notifyListeners();

      recipes = await generateRecipesUseCase(ingredients);
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void updateIngredient(
      String id, {
        String? name,
        double? quantity,
        String? unit,
      }) {
    final index = ingredients.indexWhere((i) => i.id == id);
    if (index == -1) return;

    final item = ingredients[index];
    if (name != null) item.name = name;
    if (quantity != null) item.quantity = quantity;
    if (unit != null) item.unit = unit;

    notifyListeners();
  }
}
