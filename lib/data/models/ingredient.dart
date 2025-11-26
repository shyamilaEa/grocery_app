class Ingredient {
  final String id;
  String name;
  double? quantity;
  String? unit;

  Ingredient({
    required this.id,
    required this.name,
    this.quantity,
    this.unit,
  });
}
