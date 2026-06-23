import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interns_overall_test/framework/controller/trips_controller.dart';
import 'package:interns_overall_test/ui/home/helper/common_card.dart';
import 'package:interns_overall_test/ui/home/helper/common_header.dart';
import 'package:interns_overall_test/ui/home/helper/row_layout.dart';
import 'package:interns_overall_test/ui/home/helper/widget_refresh.dart';
import 'package:interns_overall_test/ui/utils/app_constants.dart';
import 'package:interns_overall_test/ui/utils/widgets/common_text.dart';
import 'package:intl/intl.dart';

class HomeMobile extends ConsumerStatefulWidget {
  const HomeMobile({super.key});

  @override
  ConsumerState<HomeMobile> createState() => _HomeMobileState();
}

class _HomeMobileState extends ConsumerState<HomeMobile> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(tripsControllerProvider).fetchTrips();
    });
  }

  @override
  Widget build(BuildContext context) {
    final tripsController = ref.watch(tripsControllerProvider);
    final trips = tripsController.filteredTrips;

    return Scaffold(
      appBar: AppBar(
        title: const CommonText(
          text: AppConstants.strTrips,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        backgroundColor: Colors.white54,
        elevation: 0,
      ),
      body: Column(
        children: [
          //---------------------------Header Actions-----------------------------------------
          CommonHeader(),
          const SizedBox(height: 10),
          //---------------------------Search & Filter----------------------------------------
          RowLayout(),
          const SizedBox(height: 10),
          //---------------------------Trips List---------------------------------------------
          if (tripsController.isLoading)
            const Expanded(child: Center(child: CircularProgressIndicator()))
          else if (tripsController.errorMessage != null)
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CommonText(text: tripsController.errorMessage!),
                    TextButton(
                      onPressed: () => tripsController.fetchTrips(),
                      child: const Text(AppConstants.strRetry),
                    ),
                  ],
                ),
              ),
            )
          else if (trips.isEmpty)
            Expanded(
              child: Center(child: CommonText(text: AppConstants.strNoTripsFound)),
            )
          else
              widgetRefresh(tripsController, trips),

        ],
      ),
    );
  }

}
