import 'package:echess/board/board_widget.dart';
import 'package:echess/game/game.dart';
import 'package:flutter/material.dart';

class GamePage extends StatefulWidget {
  GamePage({Key key}) : super(key: key);

  @override
  _GamePageState createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  BoardWidget _board;

  final Game _game = Game();

  @override
  Widget build(BuildContext context) {
    _board = BoardWidget();
    _game.updateBoardHandle(_board);

    return Container(
      child: _board,
    );
  }
}
