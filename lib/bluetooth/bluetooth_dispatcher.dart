import 'package:echess/bluetooth/bluetooth_off_page.dart';
import 'package:echess/bluetooth/bluetooth_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_blue/flutter_blue.dart';

// Widget dispatchBasedOnBluetoothState() {
//   return StreamBuilder<BluetoothState>(
//       stream: FlutterBlue.instance.state,
//       initialData: BluetoothState.unknown,
//       builder: (c, snapshot) {
//         final state = snapshot.data;
//         if (state == BluetoothState.on) {
//           return BluetoothPage(title: 'Device selection');
//         }
//         return BluetoothOffPage(title: 'Bluetooth', bluetoothState: state);
//       });
// }

Widget dispatchBasedOnBluetoothState() => BluetoothPage(title: 'Device selection');
