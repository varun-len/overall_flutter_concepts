import 'package:flutter/material.dart';
import 'package:interns_overall_test/ui/home/helper/common_card.dart';
import 'package:interns_overall_test/ui/utils/app_constants.dart';
import 'package:intl/intl.dart';

Widget widgetRefresh(var tripsController, final trips){

  return Expanded(
    child: RefreshIndicator(
      onRefresh: () => tripsController.fetchTrips(),
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 8,
        ),
        itemCount: trips.length,
        itemBuilder: (context, index) {
          final trip = trips[index];
          //------------------------------ Date Formatting -----------------------------
          String dateRange = AppConstants.strNA;
          if (trip.scheduledStartDate != null &&
              trip.scheduledEndDate != null) {
            final start = DateTime.fromMillisecondsSinceEpoch(
              trip.scheduledStartDate!,
            );
            final end = DateTime.fromMillisecondsSinceEpoch(
              trip.scheduledEndDate!,
            );
            final formatter = DateFormat(AppConstants.strDateFormat);
            dateRange =
            "${formatter.format(start)} - ${formatter.format(end)}";
          }

          return CommonCard(trip: trip, dateRange: dateRange);
        },
        separatorBuilder: (context, index) =>
        const SizedBox(height: 12),
      ),
    ),
  );
}