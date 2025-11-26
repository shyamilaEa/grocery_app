import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/grocery_viewmodel.dart';
import 'recipes_page.dart';

class ReviewPage extends StatelessWidget {
  const ReviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<GroceryViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Review Grocery List')),
      body: vm.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          if (vm.error != null)
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                vm.error!,
                style: const TextStyle(color: Colors.red),
              ),
            ),

          Expanded(
            child: vm.ingredients.isEmpty
                ? const Center(
              child: Text('Unreadable text. Please try again.'),
            )
                : ListView.builder(
              itemCount: vm.ingredients.length,
              itemBuilder: (_, i) {
                final item = vm.ingredients[i];
                return ListTile(
                  title: Text(item.name),
                  subtitle: Text(
                    '${item.quantity ?? ''} ${item.unit ?? ''}',
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  await vm.generateRecipes();
                  if (!context.mounted) return;
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const RecipesPage(),
                    ),
                  );
                },
                child: const Text('Generate Recipes'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
