import 'package:hive/hive.dart';
import 'package:recipe_tools/core/hive/hive_type_ids.dart';
import 'package:recipe_tools/core/hive/base_hive_entity.dart';

part 'ingredient_hive.g.dart';

@HiveType(typeId: HiveTypeIds.ingredient)
class IngredientHive extends BaseHiveEntity {
  @HiveField(1)
  String name;
  @HiveField(2)
  int baseUnit;

  IngredientHive({
    required super.id,
    required this.name,
    required this.baseUnit,
  });
}
