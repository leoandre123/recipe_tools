import 'package:hive_flutter/hive_flutter.dart';
import 'package:recipe_tools/core/hive/hive_type_ids.dart';

part 'recipe_ingredient_hive.g.dart';

@HiveType(typeId: HiveTypeIds.recipeIngredient)
class RecipeIngredientHive extends HiveObject {
  @HiveField(0)
  String ingredientId;

  @HiveField(1)
  double amount;

  @HiveField(2)
  int unit;

  RecipeIngredientHive({
    required this.ingredientId,
    required this.amount,
    required this.unit,
  });
}
