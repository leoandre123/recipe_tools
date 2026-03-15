// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ingredient_pricing_hive.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class IngredientPricingHiveAdapter extends TypeAdapter<IngredientPricingHive> {
  @override
  final int typeId = 3;

  @override
  IngredientPricingHive read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return IngredientPricingHive(
      id: fields[0] as String,
      ingredientId: fields[1] as String,
      baseUnit: fields[2] as int,
      pricePerUnit: fields[3] as double,
      updatedAt: fields[4] as DateTime,
      source: fields[5] as String,
      packageSize: fields[6] as double?,
      expiresAt: fields[7] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, IngredientPricingHive obj) {
    writer
      ..writeByte(8)
      ..writeByte(1)
      ..write(obj.ingredientId)
      ..writeByte(2)
      ..write(obj.baseUnit)
      ..writeByte(3)
      ..write(obj.pricePerUnit)
      ..writeByte(4)
      ..write(obj.updatedAt)
      ..writeByte(5)
      ..write(obj.source)
      ..writeByte(6)
      ..write(obj.packageSize)
      ..writeByte(7)
      ..write(obj.expiresAt)
      ..writeByte(0)
      ..write(obj.id);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is IngredientPricingHiveAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
