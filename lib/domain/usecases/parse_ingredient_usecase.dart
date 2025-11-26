import 'package:uuid/uuid.dart';
import '../../data/models/ingredient.dart';

class ParseIngredientsUseCase {
  final _uuid = const Uuid();

  Future<List<Ingredient>> call(String text) async {
    final lines = text.split('\n');
    final List<Ingredient> result = [];

    for (final line in lines) {
      final trimmed = line.trim();
      if (trimmed.isEmpty) continue;

      final cleaned = trimmed.replaceAll('-', ' ');
      final parts = cleaned.split(RegExp(r'\s+'));

      double? quantity;
      String? unit;
      String name;

      // Very simple parsing: look for number+unit at start
      if (parts.length >= 2 &&
          double.tryParse(parts[parts.length - 2]) != null) {
        // "Tomato 1 kg"
        quantity = double.tryParse(parts[parts.length - 2]);
        unit = parts.last;
        name = parts.sublist(0, parts.length - 2).join(' ');
      } else if (parts.isNotEmpty) {
        // No quantity detected, treat whole line as name
        name = cleaned;
      } else {
        continue;
      }

      result.add(
        Ingredient(
          id: _uuid.v4(),
          name: name,
          quantity: quantity,
          unit: unit,
        ),
      );
    }

    return result;
  }
}
