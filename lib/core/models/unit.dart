// ignore_for_file: public_member_api_docs, sort_constructors_first

enum UnitType { amount, volume, weight }

enum Unit {
  piece,

  liter,
  deciliter,
  centiliter,
  milliliter,
  tablespoon,
  teaspoon,
  pinch,

  kilogram,
  gram,
}

extension UnitTypeExtension on UnitType {
  List<Unit> getUnits() {
    switch (this) {
      case UnitType.amount:
        return [Unit.piece];

      case UnitType.volume:
        return [
          Unit.liter,
          Unit.deciliter,
          Unit.centiliter,
          Unit.milliliter,
          Unit.tablespoon,
          Unit.teaspoon,
          Unit.pinch,
        ];

      case UnitType.weight:
        return [Unit.gram, Unit.kilogram];
    }
  }

  Unit getStandardUnit() {
    switch (this) {
      case UnitType.amount:
        return Unit.piece;
      case UnitType.volume:
        return Unit.liter;
      case UnitType.weight:
        return Unit.kilogram;
    }
  }
}

extension UnitExtension on Unit {
  String getAbbreviation() {
    switch (this) {
      case Unit.piece:
        return "st";
      case Unit.liter:
        return "l";
      case Unit.deciliter:
        return "dl";
      case Unit.centiliter:
        return "cl";
      case Unit.milliliter:
        return "ml";
      case Unit.tablespoon:
        return "msk";
      case Unit.teaspoon:
        return "tsk";
      case Unit.pinch:
        return "krm";
      case Unit.gram:
        return "g";
      case Unit.kilogram:
        return "kg";
    }
  }

  double get conversionFactor {
    switch (this) {
      case Unit.piece:
        return 1;
      case Unit.liter:
        return 1;
      case Unit.deciliter:
        return 0.1;
      case Unit.centiliter:
        return 0.01;
      case Unit.milliliter:
        return 0.001;
      case Unit.tablespoon:
        return 0.015;
      case Unit.teaspoon:
        return 0.005;
      case Unit.pinch:
        return 0.001;
      case Unit.gram:
        return 0.0001;
      case Unit.kilogram:
        return 1;
    }
  }

  UnitType get unitType {
    switch (this) {
      case Unit.piece:
        return UnitType.amount;
      case Unit.liter:
      case Unit.deciliter:
      case Unit.centiliter:
      case Unit.milliliter:
      case Unit.tablespoon:
      case Unit.teaspoon:
      case Unit.pinch:
        return UnitType.volume;
      case Unit.gram:
      case Unit.kilogram:
        return UnitType.weight;
    }
  }

  double convertTo(Unit other, double value) {
    return conversionFactor * value / other.conversionFactor;
  }
}
