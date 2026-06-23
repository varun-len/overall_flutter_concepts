import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interns_overall_test/framework/controller/trips_controller.dart';
import 'package:interns_overall_test/framework/repository/Trip/model/trip_model.dart';
import 'package:interns_overall_test/ui/utils/app_constants.dart';
import 'package:interns_overall_test/ui/utils/widgets/common_text.dart';

class CommonCard extends ConsumerStatefulWidget {
  final DataModel trip;
  final String dateRange;
  const CommonCard({super.key, required this.trip, required this.dateRange});

  @override
  ConsumerState<CommonCard> createState() => _CommonCardState();
}

class _CommonCardState extends ConsumerState<CommonCard> {
  @override
  Widget build(BuildContext context) {
    final tripsController=ref.watch(tripsControllerProvider);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              //---------------------------------------trip Name-------------------------
              Row(
                children: [
                  CommonText(
                    text: AppConstants.strTripName,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                  CommonText(
                    text: widget.trip.name ?? AppConstants.strNA,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: Colors.black,
                  ),
                ],
              ),
              const Icon(
                Icons.arrow_forward_ios,
                size: 14,
                color: Colors.grey,
              ),
            ],
          ),

          //-----------------------------------Mall Name------------------------------------------------
          const SizedBox(height: 8),
          Row(
            children: [
              const CommonText(
                text: AppConstants.strMallName,
                color: Colors.grey,
                fontWeight: FontWeight.w600,
              ),
              Expanded(
                child: CommonText(
                  text: widget.trip.mall?.name ?? AppConstants.strNA,
                  color: Colors.black87,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          //----------------------------------Date------------------------------------------

          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(
                Icons.calendar_month,
                size: 16,
                color: Colors.black,
              ),
              const SizedBox(width: 8),
              const CommonText(
                text: AppConstants.strDate,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
              CommonText(text: widget.dateRange, fontSize: 13),
            ],
          ),
          const SizedBox(height: 10),

          //-----------------------------------------------Trip Status-----------------------------------
          Row(
            children: [
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 4,
                      backgroundColor: tripsController.getStatusColor(
                        widget.trip.tripStatus,
                      ),
                    ),
                    const SizedBox(width: 6),
                    CommonText(
                      text:widget.trip.tripStatus ?? AppConstants.strNA,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
