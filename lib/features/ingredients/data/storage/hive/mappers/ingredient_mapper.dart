import 'package:recipe_tools/features/ingredients/data/models/ingredient.dart';
import 'package:recipe_tools/core/models/unit.dart';
import 'package:recipe_tools/features/ingredients/data/storage/hive/models/ingredient_hive.dart';

IngredientHive ingredientToHive(Ingredient i) =>
    IngredientHive(id: i.id, name: i.name, baseUnit: i.baseUnit.index);

Ingredient ingredientFromHive(IngredientHive i) =>
    Ingredient(id: i.id, name: i.name, baseUnit: Unit.values[i.baseUnit]);
