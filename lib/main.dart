import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'domain/usecases/generate_recipe_usecase.dart';
import 'domain/usecases/parse_ingredient_usecase.dart';
import 'presentation/viewmodels/grocery_viewmodel.dart';
import 'domain/usecases/run_ocr_usecase.dart';
import 'presentation/pages/camera_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => GroceryViewModel(
            runOcrUseCase: RunOcrUseCase(),
            parseIngredientsUseCase: ParseIngredientsUseCase(),
            generateRecipesUseCase: GenerateRecipesUseCase(),
          ),
        ),
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: CameraPage(),
      ),
    );
  }
}
