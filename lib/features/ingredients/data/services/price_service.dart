import 'package:recipe_tools/features/ingredients/data/repositories/hive_ingredient_pricing_repository.dart';
import 'package:recipe_tools/core/utils/iterable_extensions.dart';

class PriceService {
  Future<double?> getLowestPrice(String ingredientId) async {
    final repo = HiveIngredientPricingRepository();

    final data = await repo.getAll();

    final pricings = data
        .where(
          (x) =>
              x.ingredientId == ingredientId &&
              (x.expiresAt?.isAfter(DateTime.timestamp()) ?? true),
        )
        .toList();

    if (pricings.isEmpty) return null;

    return pricings.minBy((x) => x.pricePerUnit).pricePerUnit;
  }
}
