import 'package:flutter/material.dart';
import 'package:interns_overall_test/ui/home/mobile/home_mobile.dart';
import 'package:interns_overall_test/ui/home/web/home_web.dart';import 'package:responsive_builder/responsive_builder.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenTypeLayout.builder(
      mobile: (BuildContext context) {
        return HomeMobile();
      },
      desktop: (BuildContext context) {
        return HomeWeb();
      },
    );
  }
}