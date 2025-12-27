import 'package:flutter/material.dart';
import 'package:foodapp/config/constant/color.dart';

class BuildTextField extends StatelessWidget {
  final String hint;
  final VoidCallback? onTap;
  final bool readOnly;
  const BuildTextField({
    super.key,
    required this.hint,
    this.onTap,
    required this.readOnly,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      onTap: onTap,
      style: const TextStyle(
        fontSize: 18,
        color: FColor.fontColor,
        fontWeight: FontWeight.w600,
      ),
      readOnly: readOnly,
      decoration: InputDecoration(
        hintText: hint,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 13,
          horizontal: 15,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: FColor.secondaryLite,
      ),
    );
  }
}
