import 'package:hive_flutter/hive_flutter.dart';
import 'package:recipe_tools/core/hive/hive_type_ids.dart';
import 'package:recipe_tools/core/hive/base_hive_entity.dart';

part 'ingredient_pricing_hive.g.dart';

@HiveType(typeId: HiveTypeIds.ingredientPricing)
class IngredientPricingHive extends BaseHiveEntity {
  @HiveField(1)
  final String ingredientId;

  @HiveField(2)
  final int baseUnit;

  @HiveField(3)
  final double pricePerUnit;

  @HiveField(4)
  final DateTime updatedAt;

  @HiveField(5)
  final String source;

  @HiveField(6)
  final double? packageSize;

  @HiveField(7)
  final DateTime? expiresAt;

  IngredientPricingHive({
    required super.id,
    required this.ingredientId,
    required this.baseUnit,
    required this.pricePerUnit,
    required this.updatedAt,
    required this.source,
    this.packageSize,
    this.expiresAt,
  });
}
