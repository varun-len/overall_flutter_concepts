import 'package:flutter/material.dart';
import 'package:interns_overall_test/ui/utils/widgets/common_text.dart';

class CommonHeadingRowBetween extends StatelessWidget {
  final String child1;
  final String child2;
  final FontWeight? fontWeight1;
  final double? fontSize1;
  final Color? color1;
  final FontWeight? fontWeight2;
  final double? fontSize2;
  final Color? color2;
  final VoidCallback? onTap;

  const CommonHeadingRowBetween({
    super.key,
    required this.child1,
    required this.child2,
    this.fontWeight1,
    this.fontSize1,
    this.color1,
    this.fontWeight2,
    this.fontSize2,
    this.color2,
    this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CommonText(
            text: child1,
            color: color1,
            fontSize: fontSize1,
            fontWeight: fontWeight1
        ),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5),
            child: CommonText(
                text: child2,
                color: color2,
                fontSize: fontSize2,
                fontWeight: fontWeight2
            ),
          ),
        ),
      ],
    );
  }
}