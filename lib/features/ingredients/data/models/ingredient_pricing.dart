// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:recipe_tools/core/models/base_entity.dart';
import 'package:recipe_tools/core/models/unit.dart';

class IngredientPricing extends BaseEntity {
  final String ingredientId;

  final Unit baseUnit;
  final double pricePerUnit;

  final DateTime updatedAt;
  final String source;

  final double? packageSize;
  final DateTime? expiresAt;

  IngredientPricing({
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
