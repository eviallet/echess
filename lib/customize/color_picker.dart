import 'package:flutter/material.dart';

typedef ColorCallback = void Function(Color color);

class ColorPicker extends StatefulWidget {
  ColorPicker({Key key, @required this.onColorSelected}) : super(key: key);
  ColorCallback onColorSelected;

  @override
  _ColorPickerState createState() => _ColorPickerState();
}

class _ColorPickerState extends State<ColorPicker> {
  final _dialogSize = 100.0;
  final _bubbleSize = 50.0;
  final _bubbleSpacing = 5.0;

  static final _colors = getColors();
  static final _swatches = [200, 300, 400, 500, 600, 700, 800, 900];
  static final _colorsRow = _colors.length / _swatches.length;

  static List<Color> getColors() {
    var colors = List<Color>();
    for (var p in Colors.primaries) {
      for (var s in _swatches) {
        colors.add(p[s]);
      }
    }
    return colors;
  }

  Widget buildWidget(BuildContext context, int index) {
    return GestureDetector(
      onTap: () {
        onColorTap(context, index);
      },
      child: AnimatedContainer(
        width: _bubbleSize,
        height: _bubbleSize,
        decoration: BoxDecoration(
          color: _colors[index],
          // borderRadius: BorderRadius.circular(10.0),
        ),
        duration: Duration(
          seconds: 1,
        ),
      ),
    );
  }

  List<Widget> buildWidgets(BuildContext context) => List.generate(
        _colors.length,
        (index) => buildWidget(context, index),
      );

  void onColorTap(BuildContext context, int index) {
    widget.onColorSelected(_colors[index]);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _dialogSize,
      height: _bubbleSize * _colorsRow,
      padding: EdgeInsets.all(8.0),
      child: GridView.count(
        crossAxisCount: _swatches.length,
        // crossAxisSpacing: _bubbleSpacing,
        // mainAxisSpacing: _bubbleSpacing,
        children: buildWidgets(context),
      ),
    );
  }
}
