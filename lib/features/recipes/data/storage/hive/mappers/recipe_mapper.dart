import 'package:recipe_tools/features/recipes/data/storage/hive/mappers/recipe_ingredient_mapper.dart';

import '../../../models/recipe.dart';
import '../models/recipe_hive.dart';

RecipeHive recipeToHive(Recipe r) => RecipeHive(
  id: r.id,
  name: r.name,
  portions: r.portions,
  ingredients: r.ingredients.map(recipeIngredientToHive).toList(),
  instructions: List.of(r.instructions),
  imagePath: r.imagePath,
  createdAt: r.createdAt,
  updatedAt: r.updatedAt,
);

Recipe recipeFromHive(RecipeHive r) => Recipe(
  id: r.id,
  name: r.name,
  portions: r.portions,
  ingredients: r.ingredients.map(recipeIngredientFromHive).toList(),
  instructions: List.of(r.instructions),
  imagePath: r.imagePath,
  createdAt: r.createdAt,
  updatedAt: r.updatedAt,
);
