import 'package:flutter/material.dart';

enum ChessPieceType { King, Queen, Bishop, Knight, Rook, Pawn }
const _ChessPieceTypeCode = ['k', 'q', 'b', 'n', 'r', 'p'];

enum ChessColor { White, Black }

class ChessColorWrapper {
  String s;
  ChessColorWrapper(this.s);
  ChessColor get asEnum => this.s == 'w' ? ChessColor.White : ChessColor.Black;
}

class ChessPiece {
  String piece;

  ChessPiece(this.piece);

  ChessPieceType get type => ChessPieceType.values[_ChessPieceTypeCode.indexOf(piece.toLowerCase())];

  ChessColor get color => ChessColor.values[(piece.toLowerCase() != piece) as int];

  Image get image => Image.asset('assets/chess_pieces/${(color == ChessColor.White ? 'w' : 'b')}_$piece.png');
}
