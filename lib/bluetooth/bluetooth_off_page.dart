import 'package:flutter/material.dart';
import 'package:flutter_blue/flutter_blue.dart';

class BluetoothOffPage extends StatelessWidget {
  const BluetoothOffPage({Key key, this.title, this.bluetoothState}) : super(key: key);

  final String title;
  final BluetoothState bluetoothState;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Center(
          child: Column(
            children: [
              Icon(
                Icons.bluetooth_disabled,
                size: 96.0,
                color: Colors.blueGrey,
              ),
              Text(
                'Bluetooth is ${bluetoothState != null ? bluetoothState.toString().substring(15) : 'not available'}.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
