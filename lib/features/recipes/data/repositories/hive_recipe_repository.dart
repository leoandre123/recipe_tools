import 'package:recipe_tools/core/repositories/base_hive_repository.dart';
import 'package:recipe_tools/features/recipes/data/repositories/recipe_repository.dart';
import '../models/recipe.dart';
import '../storage/hive/models/recipe_hive.dart';
import '../storage/hive/mappers/recipe_mapper.dart';

class HiveRecipeRepository extends BaseHiveRepository<Recipe, RecipeHive>
    implements RecipeRepository {
  @override
  Recipe fromHive(RecipeHive hive) => recipeFromHive(hive);

  @override
  RecipeHive toHive(Recipe item) => recipeToHive(item);

  @override
  String get boxName => "recipe";
}
