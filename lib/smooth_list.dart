import 'package:flutter/material.dart';

class SmoothList<E extends Widget> extends StatefulWidget {
  SmoothList({Key key}) : super(key: key);

  _SmoothListState _state = new _SmoothListState<E>();

  void append(E item) => _state._append(item);
  void removeAt(int index) => _state._removeAt(index);
  void clear() => _state._clear();

  @override
  State<SmoothList> createState() => _state;
}

class _SmoothListState<E extends Widget> extends State<SmoothList> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  SmoothListAdapter<E> _listAdapter;

  @override
  void initState() {
    super.initState();
    _listAdapter = SmoothListAdapter<E>(
      listKey: _listKey,
      removedItemBuilder: _buildRemovedItem,
    );
  }

  Widget _buildItem(BuildContext context, int index, Animation<double> animation) => enterAnimation(_listAdapter[index], animation);

  Widget _buildRemovedItem(int index, BuildContext context, Animation<double> animation) => exitAnimation(_listAdapter[index], animation);

  void _append(E item) => _listAdapter.append(item);

  void _removeAt(int index) => _listAdapter.removeAt(index);

  void _clear() => _listAdapter.clear();

  @override
  Widget build(BuildContext context) {
    return Container(
      child: AnimatedList(
        key: _listKey,
        initialItemCount: 0,
        itemBuilder: _buildItem,
      ),
    );
  }
}

Widget enterAnimation(Widget child, Animation<double> animation) {
  return SlideTransition(
    position: Tween<Offset>(
      begin: const Offset(1, 0),
      end: const Offset(0, 0),
    ).animate(animation),
    child: child,
  );
}

Widget exitAnimation(Widget child, Animation<double> animation) {
  return SizeTransition(
    sizeFactor: animation,
    child: child,
  );
}

typedef RemovedItemBuilder = Widget Function(int item, BuildContext context, Animation<double> animation);

class SmoothListAdapter<E extends Widget> {
  SmoothListAdapter({@required this.listKey, @required this.removedItemBuilder});

  final GlobalKey<AnimatedListState> listKey;
  final RemovedItemBuilder removedItemBuilder;
  final _items = List<E>();

  AnimatedListState get _list => listKey.currentState;

  void append(E item) {
    _items.add(item);
    _list.insertItem(_items.length - 1);
  }

  E removeAt(int index) {
    final E removedItem = _items.removeAt(index);
    if (removedItem != null) {
      _list.removeItem(
        index,
        (BuildContext context, Animation<double> animation) {
          return removedItemBuilder(index, context, animation);
        },
      );
    }
    return removedItem;
  }

  void clear() {
    for (var i = 0; i < _items.length; i++) removeAt(0);
  }

  int get length => _items.length;

  E operator [](int index) => _items[index];

  int indexOf(E item) => _items.indexOf(item);
}
