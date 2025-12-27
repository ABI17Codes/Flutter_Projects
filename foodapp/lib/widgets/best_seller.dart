import 'package:flutter/material.dart';
import 'package:foodapp/config/constant/color.dart';

class BestSeller extends StatelessWidget {

  final String img;
  final String amount;


  const BestSeller({super.key,
  required this.img,
  required this.amount
  });

  @override
  Widget build(BuildContext context) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 10),
    child: Stack(
      children: [
        Image(image: AssetImage(img), width: 70, height: 110, fit: BoxFit.fill),
        Positioned(
          right: 2,
          bottom: 20,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 3),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.horizontal(left: Radius.circular(40)),
              color: FColor.primary,
            ),
            child: Text(
              "#$amount",
              style: TextStyle(
                color: FColor.fontColorLite,
                fontSize: 12,
                fontWeight: FontWeight.bold,
                // backgroundColor: Color(0xFFE95322),
              ),
            ),
          ),
        ),
      ],
    ),
  );

  }
}