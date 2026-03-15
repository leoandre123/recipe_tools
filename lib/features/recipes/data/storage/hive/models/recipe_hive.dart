import 'package:hive/hive.dart';
import 'package:recipe_tools/core/hive/hive_type_ids.dart';
import 'package:recipe_tools/features/recipes/data/storage/hive/models/recipe_ingredient_hive.dart';

part 'recipe_hive.g.dart';

@HiveType(typeId: HiveTypeIds.recipe)
class RecipeHive extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  int portions;

  @HiveField(3)
  List<RecipeIngredientHive> ingredients;

  @HiveField(4)
  List<String> instructions;

  @HiveField(5)
  String? imagePath;

  @HiveField(6)
  DateTime createdAt;

  @HiveField(7)
  DateTime updatedAt;

  RecipeHive({
    required this.id,
    required this.name,
    required this.portions,
    required this.ingredients,
    required this.instructions,
    required this.createdAt,
    required this.updatedAt,
    this.imagePath,
  });
}
