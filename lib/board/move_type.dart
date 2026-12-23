import 'package:flutter/material.dart';

enum MoveType {
  Selected,
  OpponentMove,
  IllegalMove,
  LegalMove,
  Check,
  Checker,
  LastMove,
  None,
}

class MoveTypeWrapper {
  List<bool> types = List.generate(MoveType.values.length, (index) => false);

  void setType(MoveType type, bool state) => types[type.index] = state;

  MoveType get majorType {
    for (var i = 0; i < types.length; i++) {
      if (types[i]) {
        return MoveType.values[i];
      }
    }
    return MoveType.None;
  }

  Color get color {
    switch (majorType) {
      case MoveType.Selected:
        return Color(0xFF497264);
      case MoveType.OpponentMove:
        return Color(0xFFF077D1);
      case MoveType.IllegalMove:
        return Color(0xFF520C0C);
      case MoveType.LegalMove:
        return Color(0xFF2186AD);
      case MoveType.Check:
        return Color(0xFFEB3C25);
      case MoveType.Checker:
        return Color(0xFFE2A549);
      case MoveType.LastMove:
        return Color(0xFFADADAD);
      default: // MoveType.None:
        return Color(0x00000000);
    }
  }
}
