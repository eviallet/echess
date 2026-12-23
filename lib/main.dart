// import 'bluetooth/bluetooth_dispatcher.dart';
import 'package:echess/game/game_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'eChess',
      theme: ThemeData(
        primarySwatch: Colors.red,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // home: dispatchBasedOnBluetoothState(),
      home: GamePage(),
    );
  }
}
