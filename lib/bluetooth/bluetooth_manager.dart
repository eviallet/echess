import 'package:flutter_blue/flutter_blue.dart';
import 'package:flutter/material.dart';
import 'bluetooth_item.dart';

typedef AddBluetoothItem = void Function(BluetoothItem);
typedef RemoveBluetoothItem = void Function(int);
typedef SearchState = void Function(bool);
typedef BoolCallback = void Function(bool);

class BluetoothManager {
  BluetoothManager({@required this.addItemFunc, @required this.removeItemFunc, @required this.searchStateFunc});

  final AddBluetoothItem addItemFunc;
  final RemoveBluetoothItem removeItemFunc;
  final SearchState searchStateFunc;

  var _bluetoothHandler = FlutterBlue.instance;

  void isEnabled(BoolCallback callback) => _bluetoothHandler.isOn.then(callback);

  void deviceFound(ScanResult device) {
    var dev = device.device;
    addItemFunc(
      BluetoothItem(
        name: dev.name,
        mac: dev.id.id,
        key: UniqueKey(),
      ),
    );
  }

  void scan() {
    searchStateFunc(true);

    _bluetoothHandler
        .scan(
      timeout: Duration(seconds: 5),
    )
        .listen((event) {
      deviceFound(event);
    }).onDone(() {
      searchStateFunc(false);
    });
  }
}
