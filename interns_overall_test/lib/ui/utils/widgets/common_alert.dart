import 'package:flutter/material.dart';
import 'package:interns_overall_test/ui/utils/app_constants.dart';
import 'package:interns_overall_test/ui/utils/widgets/common_text.dart';

class CommonAlert extends StatelessWidget {
  final String title;

  const CommonAlert({
    super.key,
    required this.title
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
        title: CommonText(text: title),
        actions: [
          TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: CommonText(text: AppConstants.strOk)
          )
        ]
    );
  }
}