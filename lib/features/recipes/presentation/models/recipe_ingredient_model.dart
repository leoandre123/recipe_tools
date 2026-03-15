import 'package:recipe_tools/core/models/unit.dart';

class RecipeIngredientModel {
  String name;
  double amount;
  Unit unit;

  RecipeIngredientModel({
    required this.name,
    required this.amount,
    required this.unit,
  });
}
