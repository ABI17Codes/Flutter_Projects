import 'package:flutter/material.dart';

class GradientButton extends StatelessWidget {
  final String text;
  final bool isLoading;
  final List<Color> colors;
  final double borderRadius;
  final double width;

  const GradientButton({
    super.key,
    required this.text,
    this.isLoading = false,
    required this.colors,
    this.borderRadius = 100,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(horizontal: 30.0, vertical: 15.0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          tileMode: TileMode.decal,
          begin: AlignmentGeometry.topCenter,
          end: AlignmentGeometry.bottomCenter,
          colors: colors,
        ),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: isLoading
          ? SizedBox(
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 3,
              ),
            )
          : Text(
              text,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
    );
  }
}
