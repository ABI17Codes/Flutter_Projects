import 'package:flutter/material.dart';
import 'package:foodapp/config/constant/color.dart';

class BuildLabel extends StatelessWidget {
  final String text;

  const BuildLabel({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 5),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: FColor.fontColor,
        ),
      ),
    );
  }
}
