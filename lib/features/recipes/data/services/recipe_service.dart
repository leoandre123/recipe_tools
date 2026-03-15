import 'package:recipe_tools/features/recipes/data/models/recipe.dart';
import 'package:recipe_tools/features/ingredients/data/services/price_service.dart';

class RecipeService {
  Future<(double price, bool containsUnpricesIngredients)> getRecipePrice(
    Recipe recipe,
  ) async {
    final pricingService = PriceService();

    var containsUnpricesIngredients = false;
    var price = 0.0;

    for (var ing in recipe.ingredients) {
      final res = await pricingService.getLowestPrice(ing.ingredientId);
      if (res == null) {
        containsUnpricesIngredients = true;
      } else {
        price += res;
      }
    }

    return (price, containsUnpricesIngredients);
  }
}
