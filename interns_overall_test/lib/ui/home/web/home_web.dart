import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interns_overall_test/framework/controller/trips_controller.dart';
import 'package:interns_overall_test/ui/home/helper/common_header.dart';
import 'package:interns_overall_test/ui/home/helper/row_layout.dart';
import 'package:interns_overall_test/ui/home/helper/widget_refresh.dart';
import 'package:interns_overall_test/ui/utils/app_constants.dart';
import 'package:interns_overall_test/ui/utils/widgets/common_text.dart';

class HomeWeb extends ConsumerStatefulWidget {
  const HomeWeb({super.key});

  @override
  ConsumerState<HomeWeb> createState() => _HomeMobileState();
}

class _HomeMobileState extends ConsumerState<HomeWeb> {
  @override
  Widget build(BuildContext context) {
    final tripsController=ref.watch(tripsControllerProvider);
    final trips = tripsController.filteredTrips;
    return Scaffold(
      body: Center(
        child: CommonText(text: "Welcome"),
      ),
    );
  }
}