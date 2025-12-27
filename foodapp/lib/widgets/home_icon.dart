import 'package:flutter/material.dart';
import 'package:foodapp/config/constant/color.dart';

class HomeIcon extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const HomeIcon({super.key, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      // margin: EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: FColor.fontColorLite,
        borderRadius: BorderRadius.circular(12),
      ),
      child: IconButton(
        icon: Icon(icon, color: FColor.primary, size: 25),
        onPressed: onTap,
      ),
    );
  }
}
