import 'dart:async';
import 'package:flutter/material.dart'; // '@required' annotation

enum StockfishResponseType {
  UCIOK,
  READYOK,
  BESTMOVE,
  LEGALMOVES,
  FEN,
  CHECKERS,
  NEXTTURN,
}

class StockfishResponse {
  StockfishResponse({@required this.type, this.datas});

  StockfishResponseType type;
  List<String> datas;

  String get data => datas[0];
}

class StockfishStream implements StreamTransformer<String, StockfishResponse> {
  // ==================================================================
  //                     CLASS AND STREAM LIFECYCLE
  // ==================================================================

  StreamController<StockfishResponse> _controller;
  Stream<String> _in;
  StreamSubscription _subscription;

  StockfishStream({bool snc: false}) {
    _controller = new StreamController<StockfishResponse>(
      onListen: _onListen,
      onCancel: _onCancel,
      onPause: () {
        _subscription.pause();
      },
      onResume: () {
        _subscription.resume();
      },
      sync: snc,
    );
  }

  StockfishStream.broadcast({bool snc: false}) {
    _controller = new StreamController<StockfishResponse>.broadcast(
      onListen: _onListen,
      onCancel: _onCancel,
      sync: snc,
    );
  }

  void _onListen() {
    _subscription = _in.listen(
      onReceive,
      onError: _controller.addError,
      onDone: _controller.close,
      cancelOnError: true,
    );
  }

  void _onCancel() {
    _subscription.cancel();
    _subscription = null;
  }

  @override
  Stream<StockfishResponse> bind(Stream<String> stream) {
    _in = stream;
    return _controller.stream;
  }

  @override
  StreamTransformer<RS, RT> cast<RS, RT>() {
    return StreamTransformer<RS, RT>(null);
  }

  // ==================================================================
  //                       PROCESS COMMUNICATION
  // ==================================================================

  var _buf = List.filled(0, '', growable: true);

  void onReceive(String line) {
    print(line);
    if (line.contains('uciok')) {
      output(
        StockfishResponse(
          type: StockfishResponseType.UCIOK,
          datas: _uciokReceived(),
        ),
      );
    } else if (line.contains('readyok')) {
      output(
        StockfishResponse(
          type: StockfishResponseType.READYOK,
          datas: [_readyokReceived(line)],
        ),
      );
    } else if (line.contains('bestmove')) {
      output(
        StockfishResponse(
          type: StockfishResponseType.BESTMOVE,
          datas: [_bestmoveReceived(line)],
        ),
      );
    } else if (line.contains('Nodes searched: ')) {
      output(
        StockfishResponse(
          type: StockfishResponseType.LEGALMOVES,
          datas: _legalmovesReceived(),
        ),
      );
    } else if (line.contains('Fen: ')) {
      output(
        StockfishResponse(
          type: StockfishResponseType.FEN,
          datas: [_fenReceived(line)],
        ),
      );

      output(
        StockfishResponse(
          type: StockfishResponseType.NEXTTURN,
          datas: [_nextTurnReceived(line)],
        ),
      );
    } else if (line.contains('Checkers: ')) {
      output(
        StockfishResponse(
          type: StockfishResponseType.CHECKERS,
          datas: _checkersReceived(line),
        ),
      );
    } else
      _buf.add(line);
  }

  void output(StockfishResponse response) {
    _buf.clear();
    _controller.add(response);
  }

  // ==================================================================
  //                FILTER DATA FROM RECEIVED MESSAGES
  // ==================================================================

  List<String> _uciokReceived() => _buf;

  String _readyokReceived(String line) => line;

  String _bestmoveReceived(String line) => _regexpLine(line, '([a-h][1-8][a-h][1-8])');

  List<String> _legalmovesReceived() => _regexpBuffer('([a-h][1-8][a-h][1-8])');

  String _fenReceived(String line) => _regexpLine(line, r':\s(.*)$');

  String _nextTurnReceived(String line) => _regexpLine(line, r'\s([wb])\s');

  List<String> _checkersReceived(String line) => _regexpLineMultiple(line, '([a-h][1-8])');

  // ==================================================================
  //                        REGEXP UTILITIES
  // ==================================================================

  String _regexpLine(String line, String expr) {
    var regexp = RegExp(expr);
    return regexp.firstMatch(line).group(1);
  }

  List<String> _regexpLineMultiple(String line, String expr) {
    var regexp = RegExp(expr);
    var matches = regexp.allMatches(line);
    return List.generate(matches.length, (i) => matches.elementAt(i).group(1));
  }

  List<String> _regexpBuffer(String expr) {
    var regexp = RegExp(expr);
    var matches = List<String>();
    for (var str in _buf) {
      var m = regexp.firstMatch(str).group(1);
      if (m != null) matches.add(m);
    }
    return matches;
  }
}
