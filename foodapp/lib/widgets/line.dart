import 'package:flutter/material.dart';

class Line extends StatelessWidget {
  final Color color;
  const Line({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Divider(
        color: color,
        height: 5,
        thickness: 1,
        indent: 10,
        endIndent: 10,
      ),
    );
  }
}
