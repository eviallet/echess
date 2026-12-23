import 'package:echess/board/chess_piece.dart';
import 'package:echess/board/move.dart';
import 'package:echess/board/move_type.dart';
import 'package:echess/board/move_validator.dart';
import 'package:echess/board/square.dart';
import 'package:flutter/material.dart';

class BoardWidget extends StatefulWidget {
  BoardWidget({Key key}) : super(key: key);

  final _state = _BoardWidgetState();

  void setFen(String fen) => _state.setFen(fen);
  void setLegalMoves(List<String> moves) => _state.legalMoves = moves;
  set moveCallback(MoveCallback mc) => _state.moveCallback = mc;

  @override
  _BoardWidgetState createState() => _state;
}

class _BoardWidgetState extends State<BoardWidget> {
  var board = List.generate(8, (x) => List.generate(8, (y) => Square(x, y)));

  set legalMoves(moves) => _moveValidator.legalMoves = moves;

  MoveValidator _moveValidator;
  MoveCallback moveCallback;

  @override
  void initState() {
    super.initState();

    // To implement on chessboard
    _moveValidator = MoveValidator(
      MoveCallbacks(onPicked: (String from) {
        setState(() {
          var mv = Move(s: from);
          print('onPicked : $from');
          board[mv.r][mv.c].setMoveType(MoveType.Selected);
        });
      }, onIllegal: (String from) {
        setState(() {
          var mv = Move(s: from);
          print('onIllegal : $from');
          board[mv.r][mv.c].setMoveType(MoveType.IllegalMove);
        });
      }, onCancelled: (String to) {
        setState(() {
          var mv = Move(s: to);
          print('onCancelled : $to');
          board[mv.r][mv.c].clearMoveType(MoveType.Selected);
        });
      }, onValidated: (String move) {
        setState(() {
          var from = Move(s: move.substring(0, 2));
          var to = Move(s: move.substring(2, 4));
          print('onValidated : $move');
          board[from.r][from.c].setMoveType(MoveType.LastMove);
          board[to.r][to.c].setMoveType(MoveType.LastMove);
          moveCallback(move);
        });
      }),
    );
  }

  void setFen(String fen) {
    setState(() {
      board = List.generate(8, (x) => List.generate(8, (y) => Square(x, y)));
      var r = 0, c = 0;

      fen = fen.substring(0, fen.indexOf(' '));

      for (var i = 0; i < fen.length; i++) {
        if (fen[i] == '/') {
          r += 1;
          c = 0;
        } else if ('12345678'.contains(fen[i])) {
          c += int.parse(fen[i]);
        } else {
          board[r][c].piece = ChessPiece(fen[i]);
          c += 1;
        }
      }
    });
  }

  void onMove(int c, int r) {
    print('Tapped ' + Move.encode(r, c));
    _moveValidator.move(Move(r: r, c: c));
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        children: List.generate(
          8,
          (c) => Column(
            children: List.generate(
              8,
              (r) => GestureDetector(
                onTap: () {
                  onMove(c, 8 - r);
                },
                child: Container(
                  child: board[r][c].image,
                  decoration: board[r][c].decoration,
                  width: 50,
                  height: 50,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
