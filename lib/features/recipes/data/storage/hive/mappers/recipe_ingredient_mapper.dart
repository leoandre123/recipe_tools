import 'package:recipe_tools/core/models/unit.dart';
import 'package:recipe_tools/features/recipes/data/models/recipe_ingredient.dart';
import 'package:recipe_tools/features/recipes/data/storage/hive/models/recipe_ingredient_hive.dart';

RecipeIngredientHive recipeIngredientToHive(RecipeIngredient i) =>
    RecipeIngredientHive(
      ingredientId: i.ingredientId,
      amount: i.amount,
      unit: i.unit.index,
    );

RecipeIngredient recipeIngredientFromHive(RecipeIngredientHive i) =>
    RecipeIngredient(
      ingredientId: i.ingredientId,
      amount: i.amount,
      unit: Unit.values[i.unit],
    );
