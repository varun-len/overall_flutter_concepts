import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:interns_overall_test/ui/utils/theme/app_colors.dart';

class CommonSvg extends StatelessWidget {
  final String svgUrl;
  final double? width;
  final double? height;
  final Color? color;

  const CommonSvg({
    super.key,
    required this.svgUrl,
    this.width,
    this.height,
    this.color
  });

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      svgUrl,
      width: width,
      height: height,
      colorFilter: ColorFilter.mode(
          color ?? AppColors.clrBlack000000,
          BlendMode.srcIn
      ),
      fit: BoxFit.cover,
    );
  }
}