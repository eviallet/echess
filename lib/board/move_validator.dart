import 'package:echess/board/move.dart';

typedef MoveCallback = void Function(String);

class MoveCallbacks {
  MoveCallbacks({this.onPicked, this.onIllegal, this.onCancelled, this.onValidated});

  MoveCallback onPicked;
  MoveCallback onIllegal;
  MoveCallback onCancelled;
  MoveCallback onValidated;
}

class MoveValidator {
  MoveValidator(this._callbacks);

  MoveCallbacks _callbacks;

  String _from = '';
  String _to = '';
  String _res = '';

  List<String> legalMoves;

  void move(Move mv) {
    String m = mv.s;

    if (_from.isEmpty) {
      _from = m;
      _callbacks.onPicked(m);
    } else if (_to.isEmpty) {
      _to = m;
    }

    if (_from.isNotEmpty && _to.isNotEmpty) {
      // isComplete
      _res = _from + _to;

      if (_from == _to) {
        // isCancelled
        _callbacks.onCancelled(_from);
        clear(from: true, to: true);
        return;
      }

      if (legalMoves != null && legalMoves.contains(_res)) {
        // isLegal
        _callbacks.onValidated(_res);
        clear(from: true, to: true);
      } else {
        _callbacks.onIllegal(_to);
        clear(to: true);
      }
    }
  }

  void clear({from: false, to: false}) {
    if (from) _from = '';
    if (to) _to = '';
  }
}
