// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:recipe_tools/core/models/base_entity.dart';
import 'package:recipe_tools/features/recipes/data/models/recipe_ingredient.dart';

class Recipe extends BaseEntity {
  String name;
  int portions;
  List<RecipeIngredient> ingredients;
  List<String> instructions;
  String? imagePath;
  DateTime createdAt;
  DateTime updatedAt;

  Recipe({
    required super.id,
    required this.name,
    required this.portions,
    required this.ingredients,
    required this.instructions,
    this.imagePath,
    required this.createdAt,
    required this.updatedAt,
  });
}
