import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recipe_tools/features/ingredients/data/repositories/hive_ingredient_repository.dart';
import 'package:recipe_tools/features/recipes/data/repositories/hive_recipe_repository.dart';
import 'package:recipe_tools/features/recipes/data/services/recipe_service.dart';
import 'package:recipe_tools/features/recipes/presentation/models/recipe_ingredient_model.dart';
import 'package:recipe_tools/features/recipes/presentation/models/recipe_model.dart';

class ListRecipesViewModel extends Notifier<List<RecipeModel>> {
  @override
  build() {
    fetchRecipes();
    return [];
  }

  Future fetchRecipes() async {
    final repo = HiveRecipeRepository();
    final recipeService = RecipeService();
    final ingredientRepository = HiveIngredientRepository();

    final recipes = await repo.getAll();

    final List<RecipeModel> result = [];

    for (final r in recipes) {
      final item = RecipeModel(
        recipeId: r.id,
        name: r.name,
        portions: r.portions,
        ingredients: await Future.wait(
          r.ingredients
              .map(
                (i) async => RecipeIngredientModel(
                  name:
                      (await ingredientRepository.getById(
                        i.ingredientId,
                      ))?.name ??
                      "Unknown",
                  amount: i.amount,
                  unit: i.unit,
                ),
              )
              .toList(),
        ),
        instructions: r.instructions,
        createdAt: r.createdAt,
        updatedAt: r.updatedAt,
        imagePath: r.imagePath,
        pricePerPortion: (await recipeService.getRecipePrice(r)).$1,
      );

      result.add(item);
    }

    state = result;
  }
}

final listRecipesViewModelProvider =
    NotifierProvider<ListRecipesViewModel, List<RecipeModel>>(
      ListRecipesViewModel.new,
    );
