import 'package:echess/customize/color_picker.dart';
import 'package:echess/customize/color_square.dart';
import 'package:echess/smooth_list.dart';
import 'package:echess/stockfish/stockfish_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:animations/animations.dart';
import 'bluetooth_item.dart';
import 'bluetooth_manager.dart';

class BluetoothPage extends StatefulWidget {
  BluetoothPage({Key key, this.title}) : super(key: key);

  final _state = _BluetoothPageState();
  final String title;
  BluetoothManager _manager;

  @override
  _BluetoothPageState createState() {
    _manager = BluetoothManager(
      addItemFunc: _state.addBluetoothItem,
      removeItemFunc: _state.removeBluetoothItem,
      searchStateFunc: _state.setLoadingState,
    );
    return _state;
  }
}

class _BluetoothPageState extends State<BluetoothPage> {
  var _list = SmoothList<BluetoothItem>();
  final _progressBarMaxSize = 10.0;
  var _progressBarSize = 0.0;
  var _currentColor = Colors.teal;
  var _switchState = false;

  final _stockfish = StockfishWrapper();

  void loadStockfish() {}

  void addBluetoothItemDebug() => setState(() {
        _list.append(BluetoothItem(
          name: 'Device name',
          mac: 'FF:AA:BE:34:E2',
          key: UniqueKey(),
        ));
      });

  void addBluetoothItem(BluetoothItem item) => setState(() {
        _list.append(item);
      });

  void removeFirstBluetoothItem() => removeBluetoothItem(0);

  void removeBluetoothItem(int index) => setState(() {
        _list.removeAt(index);
      });

  void setLoadingState(bool state) => setState(() {
        _progressBarSize = 10.0 * (state ? 1.0 : 0.0);
        _switchState = state;
      });

  Widget showColorPicker(BuildContext context) {
    return OpenContainer(
      transitionDuration: Duration(seconds: 1),
      transitionType: ContainerTransitionType.fade,
      openBuilder: (context, action) {
        return ColorSquare(
            color: Colors.teal,
            size: 40.0,
            onTap: () {
              showColorPicker(context);
            });
      },
      closedBuilder: (context, action) {
        return ColorPicker(
          onColorSelected: (Color color) => {
            _currentColor = color,
          },
        );
      },
    );
  }

  // void showColorPicker(BuildContext context) {
  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) => SimpleDialog(
  //       children: [
  //         ColorPicker(),
  //       ],
  //       titlePadding: EdgeInsets.all(0.0),
  //       contentPadding: EdgeInsets.all(0.0),
  //       shape: RoundedRectangleBorder(
  //         borderRadius: BorderRadius.all(
  //           Radius.circular(10.0),
  //         ),
  //       ),
  //     ),
  //   );
  // }

  // showGeneralDialog(
  //   context: context,
  //   pageBuilder: (context, a1, a2) {},
  //   // barrierDismissible: true,
  //   transitionDuration: Duration(seconds: 1),
  //   transitionBuilder: (context, a1, a2, child) {
  //     return ColorPicker();
  //     // titlePadding: EdgeInsets.all(0.0),
  //     // contentPadding: EdgeInsets.all(0.0),
  //     // shape: RoundedRectangleBorder(
  //     //   borderRadius: BorderRadius.all(
  //     //     Radius.circular(10.0),
  //     //   ),
  //     // ),),
  //   },
  // );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Center(
        child: Column(
          children: [
            AnimatedContainer(
              child: LinearProgressIndicator(
                minHeight: _progressBarMaxSize,
                backgroundColor: Color(0xFF2A69BB),
                color: Color(0xE7AEC8DA),
              ),
              height: _progressBarSize,
              duration: Duration(milliseconds: 250),
            ),
            Switch(
              value: _switchState,
              onChanged: setLoadingState,
              activeColor: Color(0xFF0F9662),
            ),
            ElevatedButton(
              onPressed: loadStockfish,
              child: Text('Stockfish'),
            ),
            ElevatedButton(
              onPressed: () {
                //_stockfish.close();
              },
              child: Text('Kill stockfish'),
            ),
            ElevatedButton(
              onPressed: removeFirstBluetoothItem,
              child: Text('Remove'),
            ),
            ElevatedButton(
              onPressed: () => showModalBottomSheet(
                  context: context,
                  builder: (context) => ColorPicker(
                        onColorSelected: (Color color) => {
                          _currentColor = color,
                        },
                      )),
              child: Text('Show bottom sheet'),
            ),
            Row(
              children: [
                Text('Color :'),
                ColorSquare(
                  color: _currentColor,
                  size: 40.0,
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute<void>(
                      builder: (BuildContext context) {
                        return showColorPicker(context);
                      },
                    ));
                  },
                ),
              ],
            ),
            Expanded(
              child: _list,
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addBluetoothItemDebug,
        child: Icon(Icons.add),
      ),
    );
  }
}
