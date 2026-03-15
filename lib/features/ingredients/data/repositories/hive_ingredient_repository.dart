import 'package:recipe_tools/features/ingredients/data/models/ingredient.dart';
import 'package:recipe_tools/core/repositories/base_hive_repository.dart';
import 'package:recipe_tools/features/ingredients/data/repositories/ingredient_repository.dart';
import 'package:recipe_tools/features/ingredients/data/storage/hive/mappers/ingredient_mapper.dart';
import 'package:recipe_tools/features/ingredients/data/storage/hive/models/ingredient_hive.dart';

class HiveIngredientRepository
    extends BaseHiveRepository<Ingredient, IngredientHive>
    implements IngredientRepository {
  @override
  Ingredient fromHive(IngredientHive hive) => ingredientFromHive(hive);

  @override
  IngredientHive toHive(Ingredient item) => ingredientToHive(item);

  @override
  String get boxName => "ingredient";
}
