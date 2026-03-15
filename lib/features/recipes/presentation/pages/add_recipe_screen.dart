// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:recipe_tools/features/ingredients/data/models/ingredient.dart';

import 'package:recipe_tools/core/models/unit.dart';
import 'package:recipe_tools/features/recipes/data/models/recipe.dart';
import 'package:recipe_tools/features/recipes/data/models/recipe_ingredient.dart';
import 'package:recipe_tools/features/ingredients/data/repositories/hive_ingredient_repository.dart';
import 'package:recipe_tools/features/recipes/data/repositories/hive_recipe_repository.dart';
import 'package:recipe_tools/features/ingredients/data/repositories/ingredient_repository.dart';
import 'package:recipe_tools/features/ingredients/presentation/pages/add_ingredient_screen.dart';
import 'package:recipe_tools/core/utils/iterable_extensions.dart';

import 'dart:io';
import 'package:image_picker/image_picker.dart';

class AddRecipeScreen extends StatefulWidget {
  const AddRecipeScreen({super.key});

  @override
  State<AddRecipeScreen> createState() => _AddRecipeScreenState();
}

class Instruction {
  String id;
  String text;

  Instruction({required this.id, required this.text});
}

class _AddRecipeScreenState extends State<AddRecipeScreen> {
  final List<RecipeIngredient> _ingredients = [];
  final List<Instruction> _instructions = [];

  final ImagePicker _picker = ImagePicker();
  File? _image;

  bool isValid = false;

  final IngredientRepository _ingredientRepository = HiveIngredientRepository();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _portionsController = TextEditingController();

  final Map<String, TextEditingController> _amountCtrls = {};
  final Map<String, TextEditingController> _instructionCtrls = {};

  TextEditingController _amountCtrlFor(RecipeIngredient ing) =>
      _amountCtrls.putIfAbsent(
        ObjectKey(ing).toString(),
        () => TextEditingController(text: formatAmount(ing.amount)),
      );

  TextEditingController _instructionCtrlFor(Instruction instruction) =>
      _instructionCtrls.putIfAbsent(
        instruction.id,
        () => TextEditingController(text: instruction.text),
      );

  String formatAmount(double v) {
    if (v == v.roundToDouble()) {
      return v.toInt().toString(); // 200 instead of 200.0
    }
    return v.toString();
  }

  Future<void> pickImage(ImageSource source) async {
    final XFile? picked = await _picker.pickImage(
      source: source, // or ImageSource.camera
      imageQuality: 85,
    );

    if (picked != null) {
      setState(() {
        _image = File(picked.path);
      });
    }
  }

  List<Ingredient> _allIngredients = [];

  @override
  void initState() {
    super.initState();

    loadIngredients();
  }

  Future loadIngredients() async {
    _allIngredients = await _ingredientRepository.getAll();
  }

  Future<void> onCreatePressed() async {
    final recipe = Recipe(
      id: UniqueKey().toString(),
      name: _nameController.text.trim(),
      portions: int.tryParse(_portionsController.text) ?? 0,
      ingredients: List.of(_ingredients),
      instructions: List.of(_instructions.map((i) => i.text)),
      imagePath: _image?.path, // store path
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    final repo = HiveRecipeRepository();
    await repo.upsert(recipe);

    if (mounted) Navigator.pop(context);
  }

  void addIngredient(String id) {
    final ing = getIngredient(id);
    setState(() {
      _ingredients.add(
        RecipeIngredient(ingredientId: id, amount: 0, unit: ing.baseUnit),
      );
    });
    validateRecipe();
  }

  Ingredient getIngredient(String id) =>
      _allIngredients.firstWhere((x) => x.id == id);

  void addInstruction() {
    setState(() {
      _instructions.add(Instruction(id: UniqueKey().toString(), text: ""));
    });
    validateRecipe();
  }

  void validateRecipe() {
    final valid =
        _nameController.text.isNotEmpty &&
        _portionsController.text.isNotEmpty &&
        _instructions.isNotEmpty &&
        _ingredients.isNotEmpty;

    if (valid != isValid) {
      setState(() {
        isValid = valid;
      });
    }
  }

  void cancel() {
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Expanded(
              child: TextButton(onPressed: cancel, child: const Text("Cancel")),
            ),
            Expanded(
              child: TextButton(
                onPressed: (isValid) ? onCreatePressed : null,
                child: const Text("Create"),
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            spacing: 12,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image(
                  image: _image != null
                      ? FileImage(_image!)
                      : NetworkImage(
                          'https://developers.elementor.com/docs/assets/img/elementor-placeholder-image.png',
                        ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 12,
                children: [
                  IconButton(
                    onPressed: () {
                      pickImage(ImageSource.gallery);
                    },
                    icon: Icon(Icons.image),
                  ),
                  IconButton(
                    onPressed: () {
                      pickImage(ImageSource.camera);
                    },
                    icon: Icon(Icons.camera_alt),
                  ),
                ],
              ),
              TextField(
                controller: _nameController,
                onChanged: (_) => {validateRecipe()},
                decoration: InputDecoration(labelText: "Name"),
              ),
              TextField(
                controller: _portionsController,
                onChanged: (_) => {validateRecipe()},
                decoration: InputDecoration(labelText: "Portions"),
              ),

              ExpansionTile(
                title: Text("Ingredients"),

                children: [
                  ReorderableListView(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: _ingredients
                        .map(
                          (ingredient) => Card(
                            key: ObjectKey(ingredient),
                            child: ListTile(
                              title: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  spacing: 12,
                                  children: [
                                    Text(
                                      "${_allIngredients.where((x) => x.id == ingredient.ingredientId).firstOrNull?.name}",
                                    ),
                                    Row(
                                      spacing: 24,
                                      children: [
                                        Expanded(
                                          child: TextField(
                                            controller: _amountCtrlFor(
                                              ingredient,
                                            ),
                                            keyboardType:
                                                TextInputType.numberWithOptions(
                                                  signed: false,
                                                  decimal: true,
                                                ),
                                            decoration: InputDecoration(
                                              labelText: "Amount",
                                              suffixText: ingredient.unit
                                                  .getAbbreviation(),
                                            ),
                                            onChanged: (v) {
                                              final normalized = v.replaceAll(
                                                ',',
                                                '.',
                                              );
                                              final parsed = double.tryParse(
                                                normalized,
                                              );
                                              if (parsed != null) {
                                                ingredient.amount = parsed;
                                              }
                                            },
                                          ),
                                        ),
                                        Expanded(
                                          child: DropdownMenu<Unit>(
                                            initialSelection: ingredient.unit,

                                            dropdownMenuEntries: Unit.values
                                                .map(
                                                  (u) => DropdownMenuEntry(
                                                    value: u,
                                                    label: u.name,
                                                    labelWidget: Text(u.name),
                                                  ),
                                                )
                                                .toList(),

                                            onSelected: (v) => {
                                              setState(() {
                                                ingredient.unit = v!;
                                              }),
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        )
                        .toList(),
                    onReorder: (a, b) => {},
                  ),
                  SearchAnchor(
                    builder: (context, controller) {
                      return TextButton(
                        onPressed: () => controller.openView(),
                        child: Text("Add ingredient"),
                      );
                    },
                    suggestionsBuilder: (BuildContext context, SearchController controller) {
                      final q = controller.text.trim().toLowerCase();
                      final list = q.isEmpty
                          ? _allIngredients
                          : _allIngredients
                                .where(
                                  (ing) => ing.name.toLowerCase().contains(q),
                                )
                                .toList();

                      if (list.isEmpty) {
                        return [
                          ListTile(
                            leading: Text("new"),
                            leadingAndTrailingTextStyle: TextStyle(
                              color: Colors.red,
                            ),
                            title: Text(controller.text.trim()),
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (context) => Dialog(
                                  child: Padding(
                                    padding: const EdgeInsets.all(24.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          "Do you want to create a new ingredient?",
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            TextButton(
                                              onPressed: () {
                                                Navigator.pop(context);
                                              },
                                              child: Text("No"),
                                            ),
                                            TextButton(
                                              onPressed: () async {
                                                Navigator.pop(context);
                                                final result =
                                                    await Navigator.push<
                                                      Ingredient
                                                    >(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder: (context) =>
                                                            AddIngredientScreen(
                                                              ingredient:
                                                                  Ingredient.fromName(
                                                                    controller
                                                                        .text
                                                                        .trim(),
                                                                  ),
                                                            ),
                                                      ),
                                                    );

                                                if (result != null) {
                                                  await loadIngredients();
                                                  controller.closeView("");
                                                  addIngredient(result.id);
                                                }
                                              },
                                              child: Text("Yes"),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ];
                      }

                      return list
                          .map(
                            (ing) => ListTile(
                              title: Text(ing.name),
                              onTap: () {
                                controller.closeView("");
                                addIngredient(ing.id);
                              },
                            ),
                          )
                          .toList();
                    },
                  ),
                ],
              ),
              ExpansionTile(
                title: Text("Instructions"),
                children: [
                  ReorderableListView(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: _instructions
                        .mapIndexed(
                          (instruction, i) => Card(
                            key: UniqueKey(),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ListTile(
                                leading: Badge(
                                  backgroundColor: Colors.amberAccent.shade100,
                                  textColor: const Color.fromARGB(
                                    255,
                                    96,
                                    68,
                                    8,
                                  ),
                                  padding: EdgeInsets.all(5),
                                  label: Text("${i + 1}"),
                                ),
                                title: TextField(
                                  maxLines: null,
                                  controller: _instructionCtrlFor(instruction),
                                  onChanged: (v) {
                                    instruction.text = v;
                                  },
                                ),
                              ),
                            ),
                          ),
                        )
                        .toList(),
                    onReorder: (a, b) => {
                      setState(() {
                        _instructions.reorder(a, b);
                      }),
                    },
                  ),
                  TextButton(
                    onPressed: addInstruction,
                    child: Text("Add instruction"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
