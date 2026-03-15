import 'package:recipe_tools/features/ingredients/data/models/ingredient_pricing.dart';
import 'package:recipe_tools/core/models/unit.dart';
import 'package:recipe_tools/features/ingredients/data/storage/hive/models/ingredient_pricing_hive.dart';

IngredientPricingHive ingredientPricingToHive(IngredientPricing i) =>
    IngredientPricingHive(
      id: i.id,
      baseUnit: i.baseUnit.index,
      ingredientId: i.ingredientId,
      pricePerUnit: i.pricePerUnit,
      source: i.source,
      updatedAt: i.updatedAt,
      expiresAt: i.expiresAt,
      packageSize: i.packageSize,
    );

IngredientPricing ingredientPricingFromHive(IngredientPricingHive i) =>
    IngredientPricing(
      id: i.id,
      baseUnit: Unit.values[i.baseUnit],
      ingredientId: i.ingredientId,
      pricePerUnit: i.pricePerUnit,
      source: i.source,
      updatedAt: i.updatedAt,
      expiresAt: i.expiresAt,
      packageSize: i.packageSize,
    );
