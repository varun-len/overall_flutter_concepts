import 'package:flutter/material.dart';
import 'package:interns_overall_test/ui/utils/theme/app_colors.dart';
import 'package:interns_overall_test/ui/utils/widgets/common_text.dart';

class CommonButton extends StatelessWidget {
  final double width;
  final double height;
  final Color color;
  final Color textColor;
  final String text;
  final double borderRadius;
  final double fontSize;
  final FontWeight fontWeight;
  final VoidCallback function;
  final Color borderColor;
  final double borderWidth;

  const CommonButton({
    super.key,
    required this.width,
    required this.text,
    required this.function,
    this.borderRadius = 5,
    this.color = AppColors.clrWhiteFFFFFF,
    this.textColor = AppColors.clrWhiteFFFFFF,
    this.fontSize = 14,
    this.fontWeight = FontWeight.w500,
    this.height = 50,
    this.borderColor = AppColors.clrWhiteFFFFFF,
    this.borderWidth = 0,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: function,
      borderRadius: BorderRadius.circular(30),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(
            width: borderWidth,
            color: borderColor
          )
        ),
        child: Center(
          child: CommonText(text: text, fontSize: fontSize, fontWeight: fontWeight, color: textColor),
        ),
      ),
    );
  }
}