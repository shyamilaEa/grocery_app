import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/grocery_viewmodel.dart';

class RecipesPage extends StatelessWidget {
  const RecipesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<GroceryViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Recipes')),
      body: vm.isLoading
          ? const Center(child: CircularProgressIndicator())
          : vm.recipes.isEmpty
          ? const Center(child: Text('No recipes generated'))
          : ListView.builder(
        itemCount: vm.recipes.length,
        itemBuilder: (_, i) {
          final recipe = vm.recipes[i];
          return Card(
            margin: const EdgeInsets.all(12),
            child: ListTile(
              title: Text(recipe.title),
              subtitle: Text(
                '${recipe.cuisineTag} • ${recipe.estimatedTimeMinutes} mins',
              ),
            ),
          );
        },
      ),
    );
  }
}
