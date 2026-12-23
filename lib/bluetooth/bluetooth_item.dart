import 'package:flutter/material.dart';

class BluetoothItem extends StatefulWidget {
  BluetoothItem({@required this.name, @required this.mac, @required Key key}) : super(key: key);

  final String name;
  final String mac;

  @override
  _BluetoothItemState createState() => _BluetoothItemState();
}

class _BluetoothItemState extends State<BluetoothItem> {
  _BluetoothItemState();

  void showToast() {
    final snackBar = SnackBar(content: Text('Tapped card with MAC : ' + widget.mac));

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(Icons.bluetooth_outlined, color: Color(0xFF1F6ED6), size: 36),
        title: Text(widget.name),
        subtitle: Text(widget.mac),
        onTap: showToast,
      ),
    );
  }
}
