import '../models/recipe.dart';

abstract class RecipeRepository {
  Future<List<Recipe>> getAll();
  Future<Recipe?> getById(String id);
  Future<void> upsert(Recipe recipe);
  Future<void> delete(String id);
}
