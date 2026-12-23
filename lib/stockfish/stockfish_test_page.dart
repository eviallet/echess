import 'package:echess/board/board_widget.dart';
import 'package:echess/smooth_list.dart';
import 'package:echess/stockfish/stockfish_wrapper.dart';
import 'package:flutter/material.dart';

class StockfishTestPage extends StatefulWidget {
  StockfishTestPage({Key key}) : super(key: key);

  @override
  _StockfishTestPageState createState() => _StockfishTestPageState();
}

class _StockfishTestPageState extends State<StockfishTestPage> {
  final _stockfish = StockfishWrapper();

  var _list = SmoothList<Text>();
  var _board = BoardWidget();

  void appendQuery(String query) {
    setState(() {
      _list.append(
        Text('< ' + query),
      );
    });
  }

  void appendResponse(List<String> response) {
    setState(() {
      for (var str in response) {
        _list.append(
          Text('> ' + str),
        );
      }
    });
  }

  void clearList() {
    setState(() {
      _list.clear();
    });
  }

  void updateOptions() async {
    appendQuery('options?');
    var options = await _stockfish.options();
    appendResponse(options);
  }

  void updateFen() async {
    appendQuery('fen?');
    var fen = await _stockfish.fen();
    appendResponse([fen]);
    _board.setFen(fen);
  }

  void legalMoves() async {
    appendQuery('legalMoves?');
    var moves = await _stockfish.legalMoves();
    appendResponse(moves);
  }

  void play() async {
    appendQuery('bestmove?');
    var move = await _stockfish.think();
    appendResponse([move]);
  }

  void move(String data) async {
    appendQuery('move ' + data);
    await _stockfish.move(data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Stockfish Test')),
      body: Center(
        child: Column(
          children: [
            // ElevatedButton(
            //   onPressed: updateOptions,
            //   child: Text('OPTIONS'),
            // ),
            Row(children: [
              ElevatedButton(
                onPressed: updateFen,
                child: Text('UPDATE FEN'),
              ),
              ElevatedButton(
                onPressed: legalMoves,
                child: Text('LEGAL MOVES'),
              ),
              ElevatedButton(
                onPressed: play,
                child: Text('THINK'),
              ),
              /*ElevatedButton(
                onPressed: _stockfish.close,
                child: Text('STOP'),
              ),*/
            ]),
            // ElevatedButton(
            //   onPressed: clearList,
            //   child: Text('CLEAR'),
            // ),
            TextField(
              onSubmitted: move,
            ),
            _board,
            Expanded(
              child: _list,
            ),
          ],
        ),
      ),
    );
  }
}
