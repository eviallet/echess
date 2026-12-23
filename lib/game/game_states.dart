import 'dart:collection';
import 'package:flutter/foundation.dart';
import 'package:state_machine/state_machine.dart';

enum GameStates {
  isStarted,
  isInit,
  isReady,
  isNewGame,
  isHumanTurn,
  isComputerTurn,
  isPostTurn,
  isGameOver,
  isError,
}

enum GameTransitions {
  onInit,
  onReady,
  onNewGame,
  onHumanTurn,
  onComputerTurn,
  onPostTurn,
  onGameOver,
  onError,
}

class GameMachine {
  var _fsm = StateMachine('GameStates');

  var _states = HashMap<GameStates, State>();
  var _stateTransitions = HashMap<GameTransitions, StateTransition>();

  // ==================================================================
  //                        STATES DEFINITION
  // ==================================================================

  GameMachine() {
    // Game states
    _states.addEntries(
      List.generate(
        GameStates.values.length,
        (index) => _createState(GameStates.values[index]),
      ),
    );

    // Game transitions
    _stateTransitions.addEntries([
      _createTransition(GameTransitions.onInit, [GameStates.isStarted], GameStates.isInit),
      _createTransition(GameTransitions.onReady, [GameStates.isInit], GameStates.isReady),
      _createTransition(GameTransitions.onNewGame, [GameStates.isReady, GameStates.isGameOver], GameStates.isNewGame),
      _createTransition(GameTransitions.onHumanTurn, [GameStates.isPostTurn], GameStates.isHumanTurn),
      _createTransition(GameTransitions.onComputerTurn, [GameStates.isPostTurn], GameStates.isComputerTurn),
      _createTransition(GameTransitions.onPostTurn, [GameStates.isNewGame, GameStates.isHumanTurn, GameStates.isComputerTurn], GameStates.isPostTurn),
      _createTransition(GameTransitions.onGameOver, [GameStates.isPostTurn], GameStates.isGameOver),
      _createTransition(GameTransitions.onError, _states.keys.toList(), GameStates.isError),
    ]);
  }

  // ==================================================================
  //                       MACHINE SETUP HELPERS
  // ==================================================================

  MapEntry<GameStates, State> _createState(GameStates state) => MapEntry<GameStates, State>(
        state,
        _fsm.newState(state.toString().replaceAll('GameStates.', '')),
      );

  MapEntry<GameTransitions, StateTransition> _createTransition(GameTransitions transition, List<GameStates> from, GameStates to) => MapEntry<GameTransitions, StateTransition>(
        transition,
        _fsm.newStateTransition(
          transition.toString().replaceAll('GameTransitions.', ''),
          List.generate(from.length, (index) => _states[from[index]]),
          _states[to],
        ),
      );

  // ==================================================================
  //                     MACHINE INTERACTIONS
  // ==================================================================

  void start() {
    _fsm.start(_states[GameStates.isStarted]);
    startTransition(GameTransitions.onInit);
  }

  bool isStarted() => _fsm.current() != null;

  void startTransition(GameTransitions transition) {
    print('GameMachine.startTransition - from "${_fsm.current.toString()}" ; to "${transition.toString()}"');
    _stateTransitions[transition].call();
  }

  void setListener(GameTransitions transition, VoidCallback callback) => _stateTransitions[transition].stream.listen(
        (event) {
          print('GameMachine - Starting transition => ${transition.toString()}');
          callback();
        },
      );
}
