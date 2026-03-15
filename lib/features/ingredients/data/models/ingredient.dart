// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:recipe_tools/core/models/base_entity.dart';
import 'package:recipe_tools/core/models/unit.dart';

class Ingredient extends BaseEntity {
  String name;
  Unit baseUnit;

  Ingredient({required super.id, required this.name, required this.baseUnit});

  Ingredient.fromName(this.name)
    : baseUnit = Unit.piece,
      super(id: UniqueKey().toString());

  static final Ingredient defaultIngredient = Ingredient(
    id: UniqueKey().toString(),
    name: "",
    baseUnit: Unit.piece,
  );
}
