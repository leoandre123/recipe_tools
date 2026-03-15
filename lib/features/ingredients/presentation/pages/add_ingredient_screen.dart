// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:http/http.dart' as http;

import 'package:recipe_tools/features/ingredients/data/models/ingredient.dart';
import 'package:recipe_tools/core/models/unit.dart';
import 'package:recipe_tools/features/ingredients/data/repositories/hive_ingredient_repository.dart';
import 'package:recipe_tools/core/widgets/barcode_scanner.dart';

class AddIngredientScreen extends StatefulWidget {
  final Ingredient? ingredient;
  const AddIngredientScreen({super.key, this.ingredient});

  @override
  State<AddIngredientScreen> createState() => _AddIngredientScreenState();
}

class _AddIngredientScreenState extends State<AddIngredientScreen> {
  bool _isValid = false;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _eanController = TextEditingController();

  var _unitType = UnitType.amount;

  Ingredient? _ingredient;

  @override
  void initState() {
    super.initState();

    _ingredient = widget.ingredient ?? Ingredient.defaultIngredient;
    _unitType = _ingredient!.baseUnit.unitType;
    _nameController.text = _ingredient!.name;
    validateRecipe();
  }

  Future<void> onCreatePressed() async {
    final repo = HiveIngredientRepository();
    await repo.upsert(_ingredient!);
    if (mounted) Navigator.pop(context, _ingredient);
  }

  void validateRecipe() {
    final valid = _nameController.text.isNotEmpty;

    if (valid != _isValid) {
      setState(() {
        _isValid = valid;
      });
    }
  }

  void cancel() {
    if (mounted) Navigator.pop(context);
  }

  String btoa(String str) {
    final bytes = utf8.encode(str);
    final base64Str = base64.encode(bytes);
    return base64Str;
  }

  Future<double> fetchEan(String ean) async {
    final res = await http.get(
      Uri.parse("https://world.openfoodfacts.net/api/v2/product/$ean.json"),
      headers: {"Authorization": "Basic ${btoa("off:off")}"},
    );

    final obj = jsonDecode(res.body);

    final energy = obj["product"]?["nutriments"]?["energy-kcal"];

    if (energy is double) return energy;

    if (energy is int) return (energy).toDouble();

    return -1.0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          spacing: 12,
          children: [
            Expanded(
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.red.shade400,
                  foregroundColor: Colors.white,
                  textStyle: TextStyle(fontWeight: FontWeight.bold),
                ),
                onPressed: cancel,
                child: Text(
                  "Cancel",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            Expanded(
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: Color.fromARGB(255, 248, 229, 83),
                  foregroundColor: Colors.black,
                  textStyle: TextStyle(fontWeight: FontWeight.bold),
                ),

                onPressed: (_isValid) ? onCreatePressed : null,
                child: Text(
                  "Ok",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
      body: _ingredient == null
          ? CircularProgressIndicator()
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 12,

                children: [
                  Text(
                    "New Ingredient",
                    style: Theme.of(context).textTheme.displaySmall,
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    "Add a new ingredient to the ingredient bank",
                    style: Theme.of(context).textTheme.bodyLarge,
                    textAlign: TextAlign.center,
                  ),
                  TextField(
                    controller: _nameController,
                    onChanged: (v) {
                      _ingredient!.name = v;
                      validateRecipe();
                    },
                    decoration: InputDecoration(labelText: "Name"),
                  ),
                  TextField(
                    controller: _priceController,
                    onChanged: (v) {
                      validateRecipe();
                    },
                    decoration: InputDecoration(
                      suffixText:
                          "kr/${_ingredient!.baseUnit.getAbbreviation()}",
                      prefixIcon: Icon(Icons.credit_card),
                      labelText: "Price",
                    ),
                  ),
                  DropdownMenu<UnitType>(
                    width: double.infinity,
                    enableFilter: false,
                    enableSearch: false,
                    label: const Text("Unit type"),
                    requestFocusOnTap: false,
                    onSelected: (value) {
                      if (value != null) {
                        setState(() {
                          _unitType = value;
                        });
                      }
                    },
                    dropdownMenuEntries: UnitType.values
                        .map(
                          (unitType) => DropdownMenuEntry(
                            value: unitType,
                            labelWidget: Text(unitType.name),
                            label: unitType.name,
                          ),
                        )
                        .toList(),
                  ),
                  Text("Unit", style: Theme.of(context).textTheme.labelLarge),
                  DropdownMenu(
                    width: double.infinity,
                    enableFilter: false,
                    enableSearch: false,
                    initialSelection: _unitType.getStandardUnit(),
                    dropdownMenuEntries: _unitType
                        .getUnits()
                        .map(
                          (unit) => DropdownMenuEntry(
                            value: unit,
                            labelWidget: Text(unit.name),
                            label: unit.name,
                          ),
                        )
                        .toList(),
                    onSelected: (v) {
                      setState(() {
                        _ingredient!.baseUnit = v ?? Unit.piece;
                      });
                    },
                  ),

                  TextField(
                    controller: _eanController,
                    decoration: InputDecoration(
                      labelText: "EAN",

                      suffixIcon: IconButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) => Dialog.fullscreen(
                              child: Column(
                                children: [
                                  Expanded(
                                    child: BarcodeScanner(
                                      onDone: (res) {
                                        if (res != null) {
                                          _eanController.text = res;
                                          Navigator.pop(context);

                                          fetchEan(res).then(
                                            (energy) => (_eanController.text =
                                                energy.toString()),
                                          );
                                        }
                                      },
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: Text("BACK"),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                        icon: Icon(Icons.qr_code_scanner),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
