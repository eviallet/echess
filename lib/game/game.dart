import 'dart:collection';

import 'package:echess/board/board_widget.dart';
import 'package:echess/board/chess_piece.dart';
import 'package:echess/game/game_states.dart';
import 'package:echess/stockfish/stockfish_wrapper.dart';

enum Players { Human, Computer, Online }

class Game {
  // ==================================================================
  //                      SINGLETON DEFINITION
  // ==================================================================

  static Game _instance;

  factory Game() {
    if (_instance != null) {
      throw StateError('A single instance of the Game can be initialized.');
    }

    _instance = Game._();
    return _instance;
  }

  // ==================================================================
  //                           GAME FLOW
  // ==================================================================

  GameMachine _gameMachine;
  StockfishWrapper _stockfish;
  BoardWidget _boardWidget;
  HashMap<ChessColor, Players> _players;

  Game._() {
    _gameMachine = GameMachine();
    _stockfish = StockfishWrapper();
    _players = HashMap.fromEntries([
      MapEntry(ChessColor.White, Players.Human),
      MapEntry(ChessColor.Black, Players.Computer),
    ]);

    _gameMachine.setListener(GameTransitions.onInit, onInit);
    _gameMachine.setListener(GameTransitions.onReady, onReady);
    _gameMachine.setListener(GameTransitions.onNewGame, onNewGame);
    _gameMachine.setListener(GameTransitions.onHumanTurn, onHumanTurn);
    _gameMachine.setListener(GameTransitions.onComputerTurn, onComputerTurn);
    _gameMachine.setListener(GameTransitions.onPostTurn, onPostTurn);
    _gameMachine.setListener(GameTransitions.onGameOver, onGameOver);
    _gameMachine.setListener(GameTransitions.onError, onError);
  }

  void updateBoardHandle(BoardWidget board) {
    _boardWidget = board;
    _boardWidget.moveCallback = onHumanTurnCompleted;
  }

  // ==================================================================
  //                          GAME STATES
  // ==================================================================

  void onInit() async {
    await _stockfish.begin();

    _gameMachine.startTransition(GameTransitions.onReady);
  }

  void onReady() async {
    _gameMachine.startTransition(GameTransitions.onNewGame);
  }

  void onNewGame() async {
    await _stockfish.newGame();
    // _stockfish.setFen('k7/1Q6/2K5/8/8/8/8/8 b - - 0 1'); // mat
    //_stockfish.setFen('k7/8/1QK5/8/8/8/8/8 b - - 0 1'); // pat

    _gameMachine.startTransition(GameTransitions.onPostTurn);
  }

  void onHumanTurn() async {
    List<String> legalMoves = await _stockfish.legalMoves();

    _boardWidget.setLegalMoves(legalMoves);
  }

  void onHumanTurnCompleted(String move) async {
    await _stockfish.move(move);

    _gameMachine.startTransition(GameTransitions.onPostTurn);
  }

  void onComputerTurn() async {
    var move = await _stockfish.think();
    await _stockfish.move(move);

    _gameMachine.startTransition(GameTransitions.onPostTurn);
  }

  void onPostTurn() async {
    var fen = await _stockfish.fen();
    _boardWidget.setFen(fen);

    var nextTurn = await _stockfish.nextTurn();

    switch (_players[ChessColorWrapper(nextTurn).asEnum]) {
      case Players.Human:
        _gameMachine.startTransition(GameTransitions.onHumanTurn);
        break;
      case Players.Computer:
        _gameMachine.startTransition(GameTransitions.onComputerTurn);
        break;
      case Players.Online:
        break;
    }
  }

  void onGameOver() async {}

  void onError() async {}
}
