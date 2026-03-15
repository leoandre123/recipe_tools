// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:recipe_tools/features/recipes/presentation/models/recipe_ingredient_model.dart';

class RecipeModel {
  String recipeId;
  String name;
  int portions;
  List<RecipeIngredientModel> ingredients;
  List<String> instructions;
  String? imagePath;
  DateTime createdAt;
  DateTime updatedAt;

  double? pricePerPortion;

  RecipeModel({
    required this.recipeId,
    required this.name,
    required this.portions,
    required this.ingredients,
    required this.instructions,
    this.imagePath,
    required this.createdAt,
    required this.updatedAt,
    this.pricePerPortion,
  });
}
