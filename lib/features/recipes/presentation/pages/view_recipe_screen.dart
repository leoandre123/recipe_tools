// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recipe_tools/core/utils/iterable_extensions.dart';
import 'package:recipe_tools/features/recipes/presentation/viewmodels/view_recipe_viewmodel.dart';

class ViewRecipeScreen extends ConsumerStatefulWidget {
  final String recipeId;

  const ViewRecipeScreen({super.key, required this.recipeId});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ViewRecipeScreenState();
}

class _ViewRecipeScreenState extends ConsumerState<ViewRecipeScreen> {
  List<bool>? _isFinished;

  @override
  void initState() {
    super.initState();

    _isFinished = List.filled(10, false);
  }

  @override
  Widget build(BuildContext context) {
    final model = ref.watch(viewRecipesViewModelProvider(widget.recipeId));
    final vm = ref.read(viewRecipesViewModelProvider(widget.recipeId).notifier);

    if (model == null) {
      return const Center(child: CircularProgressIndicator());
    } else {
      return Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              spacing: 20,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: const Image(
                    image: NetworkImage(
                      'https://img.koket.se/standard-mega/kottbullar-potatispure-graddsas-inlagd-gurka-och-rarorda-lingon.jpg',
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 5,
                  children: [
                    Badge(
                      label: Text("${model.pricePerPortion}kr"),
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      backgroundColor: Colors.cyan,
                    ),
                    Badge(
                      label: Text("749kcal"),
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      backgroundColor: Colors.green,
                    ),
                  ],
                ),

                Text(
                  "Beskrivning",
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                const Text(
                  'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Vivamus auctor nulla ac finibus dignissim. Maecenas feugiat at nulla molestie lobortis. Morbi id diam sollicitudin, sodales ligula sit amet, molestie risus.',
                ),
                Text("Info", style: Theme.of(context).textTheme.displaySmall),
                Text(
                  "Ingredienser",
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                Column(
                  children: model.ingredients
                      .map(
                        (ingredient) => Card(
                          child: ListTile(
                            title: Text(ingredient.name),
                            leading: Text(
                              "${ingredient.amount}${ingredient.unit.name}",
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
                Text(
                  "Instruktioner",
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                Column(
                  children: model.instructions
                      .mapIndexed(
                        (instruction, i) => Card(
                          child: ListTile(
                            title: Text(instruction),
                            leading: Checkbox(
                              value: _isFinished?[i],
                              onChanged: (value) => {
                                setState(() {
                                  _isFinished?[i] = value ?? false;
                                }),
                              },
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton.small(
          onPressed: () => {if (mounted) Navigator.pop(context)},
          shape: CircleBorder(),
          child: const Icon(Icons.arrow_back),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation
            .startTop, // This trailing comma makes auto-formatting nicer for build methods.
      );
    }
  }
}
