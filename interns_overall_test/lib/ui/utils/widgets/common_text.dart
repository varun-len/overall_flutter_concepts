import 'package:flutter/material.dart';
import 'package:interns_overall_test/ui/utils/theme/app_colors.dart';

class CommonText extends StatelessWidget {
  final String text;
  final Color? color;
  final FontWeight? fontWeight;
  final double? fontSize;
  final int? maxLines;
  final TextStyle? textStyle;
  final String fontFamily;
  final TextAlign? textAlign;
  final TextOverflow? textOverflow;
  final FontStyle? fontStyle;
  final Color? decorationColor;
  final TextDecoration? decoration;
  final TextDecorationStyle? textDecorationStyle;

  const CommonText({
    super.key,
    required this.text,
    this.color = AppColors.clrBlack000000,
    this.fontWeight,
    this.fontSize,
    this.maxLines,
    this.textStyle,
    this.fontFamily = "Poppins",
    this.textAlign,
    this.textOverflow,
    this.fontStyle,
    this.decorationColor,
    this.decoration,
    this.textDecorationStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign ?? TextAlign.start,
      maxLines: maxLines ?? 2,
      style:
          textStyle ??
          TextStyle(
            overflow: textOverflow ?? TextOverflow.ellipsis,
            color: color,
            fontWeight: fontWeight ?? FontWeight.w500,
            fontSize: fontSize ?? 14,
            fontFamily: fontFamily,
            fontStyle: fontStyle ?? FontStyle.normal,
            decorationColor: decorationColor ?? AppColors.clrBlack000000,
            decoration: decoration ?? TextDecoration.none,
            decorationStyle: textDecorationStyle
          ),
    );
  }
}