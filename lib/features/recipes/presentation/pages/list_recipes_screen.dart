import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recipe_tools/features/recipes/presentation/pages/add_recipe_screen.dart';
import 'package:recipe_tools/features/recipes/presentation/pages/view_recipe_screen.dart';
import 'package:recipe_tools/features/recipes/presentation/viewmodels/list_recipes_viewmodel.dart';
import 'package:recipe_tools/features/recipes/presentation/widgets/recipe_card.dart';

class ListRecipesScreen extends ConsumerWidget {
  const ListRecipesScreen({super.key});

  static const String defaultImage =
      "https://developers.elementor.com/docs/assets/img/elementor-placeholder-image.png";

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final model = ref.watch(listRecipesViewModelProvider);
    final vm = ref.read(listRecipesViewModelProvider.notifier);

    final recipes = model;

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        shape: CircleBorder(),
        onPressed: () async {
          await Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => AddRecipeScreen()));
        },
        child: Icon(Icons.add),
      ),
      body: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).appBarTheme.backgroundColor,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
            ),

            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Text(
                    "Recipes",
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.search),
                      hint: Text("Search recipes..."),
                      suffixIcon: IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.tune),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          if (model == null)
            Expanded(child: const Center(child: CircularProgressIndicator()))
          else if (model!.isEmpty)
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 100,
                    child: Image(
                      image: NetworkImage(
                        "https://images.vexels.com/media/users/3/331144/isolated/preview/b034706be516238bee9dac407812b10c-computer-icon-with-a-sad-face.png",
                      ),
                    ),
                  ),
                  Text("No recipes added"),
                ],
              ),
            )
          else
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    spacing: 12,
                    children: [
                      Row(
                        children: [
                          Text("${model?.length ?? '-'} recipes"),
                          Spacer(),
                        ],
                      ),
                      Column(
                        spacing: 12,
                        children: model!
                            .map(
                              (recipe) => RecipeCard(
                                recipe: recipe,
                                onClick: () async {
                                  await Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => ViewRecipeScreen(
                                        recipeId: recipe.recipeId,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
