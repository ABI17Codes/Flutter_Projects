import 'package:flutter/material.dart';
import 'package:foodapp/config/constant/color.dart';

class CategoryItem extends StatelessWidget {
  final IconData icon;
  final String name;

  const CategoryItem({super.key, required this.icon, required this.name});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 55,
          height: 70,
          // padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: FColor.secondaryLite,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Icon(
            icon,
            color: FColor.primary,
            size: 35,
            // fontWeight: FontWeight.w100,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          name,
          style: TextStyle(
            // color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
