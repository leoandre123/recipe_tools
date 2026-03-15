import 'package:recipe_tools/core/models/unit.dart';

class RecipeIngredient {
  String ingredientId;
  double amount;
  Unit unit;

  RecipeIngredient({
    required this.ingredientId,
    required this.amount,
    required this.unit,
  });
}
