// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_ingredient_hive.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class RecipeIngredientHiveAdapter extends TypeAdapter<RecipeIngredientHive> {
  @override
  final int typeId = 1;

  @override
  RecipeIngredientHive read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return RecipeIngredientHive(
      ingredientId: fields[0] as String,
      amount: fields[1] as double,
      unit: fields[2] as int,
    );
  }

  @override
  void write(BinaryWriter writer, RecipeIngredientHive obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.ingredientId)
      ..writeByte(1)
      ..write(obj.amount)
      ..writeByte(2)
      ..write(obj.unit);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RecipeIngredientHiveAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
