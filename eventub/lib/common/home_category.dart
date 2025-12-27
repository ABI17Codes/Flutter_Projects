import 'package:flutter/material.dart';

Widget homeCategory(IconData icon, String label, Color color) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 18, vertical: 12),
    margin: EdgeInsets.only(right: 10),
    alignment: Alignment.center,

    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(30),
      // boxShadow: [
      //   BoxShadow(
      //     color: Colors.black.withValues(alpha: 0.2), // shadow color
      //     spreadRadius: 5, // how much it expands
      //     blurRadius: 20, // softness
      //     offset: Offset(2, 0), // shadow position (x,y)
      //     blurStyle: BlurStyle.solid,
      //   ),
      // ],
    ),
    child: Row(
      spacing: 10,
      children: [
        Icon(icon, color: Colors.white),
        Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    ),
  );
}
