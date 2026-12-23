import 'dart:async';

import 'package:echess/stockfish/stockfish_stream.dart';
import 'package:stockfish/stockfish.dart';

class StockfishQuery {
  static const UCI = 'uci';
  static const OPTIONS = UCI;
  static const READY = 'isready';
  static const NEWGAME = 'ucinewgame';
  static const BESTMOVE = 'go depth 3';
  static const LEGALMOVES = 'go perft 1';
  static const INFOS = 'd';
  static const FEN = INFOS;
  static const NEXTTURN = FEN;
  static const CHECKERS = INFOS;

  String query;
  StockfishResponseType awaitedResponseType;

  StockfishQuery(this.query, this.awaitedResponseType);
}

class StockfishWrapper {
  // ==================================================================
  //                           CLASS LIFECYCLE
  // ==================================================================

  Stockfish _engine;
  Stream<StockfishResponse> _stream;

  StockfishWrapper();

  // ==================================================================
  //                        ASYNC COMMUNICATION
  // ==================================================================

  Future<StockfishResponse> listen(StockfishQuery sq) async {
    var response = _stream.where((rt) => sq.awaitedResponseType == rt.type).first;
    _engine.stdin = sq.query;
    return await response;
  }

  // ==================================================================
  //                            CHESS GAME
  // ==================================================================

  final _moves = [];

  Future<void> begin() async {
    // Create the engine and redirect its stream through StockfishStream
    _engine = await stockfishAsync();
    _stream = _engine.stdout.where((line) => line.isNotEmpty).transform(StockfishStream.broadcast());

    // Initialize the engine
    await listen(StockfishQuery(StockfishQuery.UCI, StockfishResponseType.UCIOK));
    await isReady();
    print('> Stockfish begin : readyok');
  }

  Future<void> newGame() async {
    _moves.clear();
    _engine.stdin = StockfishQuery.NEWGAME;
    await isReady();
  }

  Future<String> isReady() async => (await listen(StockfishQuery(StockfishQuery.READY, StockfishResponseType.READYOK))).data;

  Future<List<String>> options() async => (await listen(StockfishQuery(StockfishQuery.OPTIONS, StockfishResponseType.UCIOK))).datas;

  Future<List<String>> legalMoves() async => (await listen(StockfishQuery(StockfishQuery.LEGALMOVES, StockfishResponseType.LEGALMOVES))).datas;

  Future<String> think() async => (await listen(StockfishQuery(StockfishQuery.BESTMOVE, StockfishResponseType.BESTMOVE))).data;

  Future<String> fen() async => (await listen(StockfishQuery(StockfishQuery.FEN, StockfishResponseType.FEN))).data;

  Future<void> setFen(String fen) async {
    await newGame();
    _engine.stdin = 'position fen ' + fen;
    await isReady();
  }

  Future<String> nextTurn() async => (await listen(StockfishQuery(StockfishQuery.NEXTTURN, StockfishResponseType.NEXTTURN))).data;

  Future<List<String>> checkers() async => (await listen(StockfishQuery(StockfishQuery.CHECKERS, StockfishResponseType.CHECKERS))).datas;

  Future<void> move(String move) async {
    _moves.add(move);
    _engine.stdin = 'position startpos moves ' + _moves.join(' ');
    await isReady();
  }

  // ==================================================================
  //                           CHESS OPTIONS
  // ==================================================================

  var _options;

  void setElo(int elo) {
    var re = RegExp(r"UCI_Elo type spin default \d+ min (?<min>\d+) max (?<max>\d+)");
    var match = re.firstMatch(_options);
    elo = elo.clamp(
      int.parse(match.namedGroup('min')),
      int.parse(match.namedGroup('max')),
    );

    _setOption('UCI_LimitStrength', '1');
    _setOption('UCI_Elo', elo.toString());
  }

  void _setOption(String name, String value) {
    _engine.stdin = 'setoption name ' + name + ' value ' + value;
  }
}
