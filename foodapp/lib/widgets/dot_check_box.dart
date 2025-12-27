import 'package:flutter/material.dart';
import 'package:foodapp/config/constant/color.dart';

class DotCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final Color activeColor;
  final Color inactiveColor;

  const DotCheckbox({
    Key? key,
    required this.value,
    required this.onChanged,
    this.activeColor = Colors.deepOrange,
    this.inactiveColor = FColor.primary,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Container(
        width: 20,
        height: 20,
        decoration: BoxDecoration(
          shape: BoxShape.circle,

          border: Border.all(color: activeColor, width: 2),
        ),
        child: Container(
          width: 10,
          height: 10,
          margin: EdgeInsets.all(2),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: value ? activeColor : inactiveColor,
              width: 2,
            ),
          ),
          child: Center(
            child: value
                ? Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: activeColor,
                    ),
                  )
                : null,
          ),
        ),
      ),
    );
  }
}
