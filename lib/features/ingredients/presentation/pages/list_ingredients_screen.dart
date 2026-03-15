import 'package:flutter/material.dart';
import 'package:recipe_tools/features/ingredients/data/models/ingredient.dart';
import 'package:recipe_tools/features/ingredients/data/repositories/hive_ingredient_repository.dart';
import 'package:recipe_tools/features/ingredients/data/repositories/ingredient_repository.dart';
import 'package:recipe_tools/features/ingredients/presentation/pages/add_ingredient_screen.dart';

class ListIngredientsScreen extends StatefulWidget {
  const ListIngredientsScreen({super.key});

  @override
  State<StatefulWidget> createState() => _ListIngredientsScreenState();
}

class _ListIngredientsScreenState extends State<ListIngredientsScreen> {
  late final IngredientRepository _repo;
  List<Ingredient>? _ingredients;

  String _searchTerm = "";

  List<Ingredient>? _sortedIngredient;

  @override
  void initState() {
    super.initState();

    _repo = HiveIngredientRepository();
    _loadIngredients();
  }

  Future<void> _loadIngredients() async {
    final data = await _repo.getAll();
    if (!mounted) return;
    setState(() {
      _ingredients = data;
      if (_searchTerm.isEmpty) {
        _sortedIngredient = _ingredients;
      } else {
        _sortedIngredient = _ingredients
            ?.where(
              (x) => x.name.toLowerCase().contains(_searchTerm.toLowerCase()),
            )
            .toList();
      }
    });
  }

  Future<void> viewIngredient(String id) async {}

  Future<void> createIngredient() async {
    await Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => AddIngredientScreen()));

    await _loadIngredients();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        shape: CircleBorder(),
        onPressed: () => createIngredient(),
        child: Icon(Icons.add),
      ),

      body: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).canvasColor,
              boxShadow: [BoxShadow(blurRadius: 1)],
            ),

            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 12,
                children: [
                  Text(
                    "Ingredients",
                    style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.search),
                      hint: Text("Search ingredients..."),
                      suffixIcon: IconButton(
                        icon: Icon(Icons.tune),
                        onPressed: () {},
                      ),
                    ),
                    onChanged: (v) {
                      if (v.isEmpty) {
                        _sortedIngredient = _ingredients;
                      } else {
                        _sortedIngredient = _ingredients
                            ?.where(
                              (x) => x.name.toLowerCase().contains(
                                v.toLowerCase(),
                              ),
                            )
                            .toList();
                      }
                      setState(() {
                        _searchTerm = v;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),

          if (_ingredients == null)
            Expanded(child: Center(child: CircularProgressIndicator()))
          else if (_ingredients!.isEmpty)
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
                  Text("No ingredients added"),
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
                          Text("${_ingredients?.length ?? '-'} ingredients"),
                          Spacer(),
                        ],
                      ),
                      Column(
                        spacing: 2,
                        children: _sortedIngredient!
                            .map(
                              (ingredient) => Card(
                                child: Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Row(
                                    children: [
                                      Text(ingredient.name),
                                      Spacer(),
                                      IconButton(
                                        onPressed: () {
                                          Navigator.of(context).push(
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  AddIngredientScreen(
                                                    ingredient: ingredient,
                                                  ),
                                            ),
                                          );
                                        },
                                        icon: Icon(Icons.edit),
                                      ),
                                      IconButton(
                                        onPressed: () {},
                                        icon: Icon(Icons.delete),
                                      ),
                                    ],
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
            ),
        ],
      ),
    );
  }
}
