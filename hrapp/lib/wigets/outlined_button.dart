import 'package:flutter/material.dart';
import 'package:hrapp/congfig/app_color.dart';

class CustomOutlinedButton extends StatelessWidget {
  final String text;
  final Color borderColor;
  final Color textColor;
  final double borderRadius;
  final double width;
  final bool isLoading;
  final IconData? icon; // 👈 optional icon

  const CustomOutlinedButton({
    super.key,
    required this.text,
    required this.borderColor,
    required this.textColor,
    required this.borderRadius,
    required this.width,
    this.isLoading = false,
    this.icon, // 👈 optional icon
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 15.0),
      decoration: BoxDecoration(
        border: Border.all(color: borderColor, width: 1),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: isLoading
          ? const SizedBox(
              height: 25,
              width: 25,
              child: CircularProgressIndicator(
                color: AppColor.primary,
                strokeWidth: 2.5,
              ),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(icon, color: textColor, size: 25),
                  const SizedBox(width: 8),
                ],
                Text(
                  text,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: textColor,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
    );
  }
}
