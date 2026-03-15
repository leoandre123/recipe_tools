import 'package:recipe_tools/features/ingredients/data/models/ingredient_pricing.dart';
import 'package:recipe_tools/core/repositories/base_hive_repository.dart';
import 'package:recipe_tools/features/ingredients/data/repositories/ingredient_pricing_repository.dart';
import 'package:recipe_tools/features/ingredients/data/storage/hive/mappers/ingredient_pricing_mapper.dart';
import 'package:recipe_tools/features/ingredients/data/storage/hive/models/ingredient_pricing_hive.dart';

class HiveIngredientPricingRepository
    extends BaseHiveRepository<IngredientPricing, IngredientPricingHive>
    implements IngredientPricingRepository {
  @override
  String get boxName => "ingredientPricing";

  @override
  IngredientPricing fromHive(IngredientPricingHive hive) =>
      ingredientPricingFromHive(hive);

  @override
  IngredientPricingHive toHive(IngredientPricing item) =>
      ingredientPricingToHive(item);
}
