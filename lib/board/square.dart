import 'package:echess/board/move_type.dart';
import 'package:flutter/material.dart';
import 'package:echess/board/chess_piece.dart';

class Square {
  var row;
  var col;
  ChessPiece piece;
  var isBlack;
  var moveTypeWrapper = new MoveTypeWrapper();

  Square(this.row, this.col, {this.piece}) {
    isBlack = ((row + col * 7) % 2) == 0;
  }

  Image get image => piece == null ? null : piece.image;

  void setMoveType(MoveType type) => moveTypeWrapper.setType(type, true);

  void clearMoveType(MoveType type) => moveTypeWrapper.setType(type, false);

  BoxDecoration get decoration => BoxDecoration(
        border: Border.all(
          width: 5.0,
          color: moveTypeWrapper.color,
        ),
        color: isBlack ? Color(0xFF745A3C) : Color(0xFFD4CABE),
      );
}
