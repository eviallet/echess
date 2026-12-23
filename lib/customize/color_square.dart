import 'package:flutter/material.dart';

class ColorSquare extends StatelessWidget {
  const ColorSquare({
    Key key,
    @required this.color,
    @required this.size,
    @required this.onTap,
  }) : super(key: key);

  final Color color;
  final double size;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(size),
          boxShadow: [
            BoxShadow(
              offset: Offset(2, 2),
              color: Color(0x69888888),
              blurRadius: 3.0,
            ),
          ],
          // border: Border.all(
          //   color: Colors.white,
          //   width: 3,
          // ),
        ),
        width: size,
        height: size,
      ),
      onTap: onTap,
    );
  }
}
