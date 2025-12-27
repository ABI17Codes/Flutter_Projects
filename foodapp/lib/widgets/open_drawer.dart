import 'package:flutter/material.dart';
import 'package:foodapp/config/constant/color.dart';

class OpenDrawer extends StatelessWidget {
  final IconData icon;
  final String name;
  final VoidCallback onTap;
  const OpenDrawer({
    super.key,
    required this.icon,
    required this.name,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.all(0),
      leading: Container(
        padding: EdgeInsets.all(4),
        margin: EdgeInsets.only(left: 30, right: 15),
        decoration: BoxDecoration(
          color: FColor.fontColorLite,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Icon(icon, color: FColor.primary, size: 35),
      ),
      title: Text(
        name,
        style: TextStyle(
          color: FColor.fontColorLite,
          fontSize: 20,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
    );
  }
}
