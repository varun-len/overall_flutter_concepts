import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interns_overall_test/framework/controller/trips_controller.dart';
import 'package:interns_overall_test/ui/utils/app_constants.dart';
import 'package:interns_overall_test/ui/utils/widgets/common_text.dart';

class RowLayout extends ConsumerStatefulWidget {
  const RowLayout({super.key});

  @override
  ConsumerState<RowLayout> createState() => _RowLayoutState();
}

class _RowLayoutState extends ConsumerState<RowLayout> {
  @override
  Widget build(BuildContext context) {
    final tripsController=ref.watch(tripsControllerProvider);
    return  Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: TextField(
              controller: tripsController.controller,
              enabled: !tripsController.switchValue,
              decoration: InputDecoration(
                hintText: tripsController.switchValue
                    ? AppConstants.strSearchDisabled
                    : AppConstants.strSearchTrips,
                prefixIcon: const Icon(Icons.search),
                isDense: true,
                fillColor: tripsController.switchValue
                    ? Colors.grey.shade100
                    : Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey)
                ),
              ),
            ),
          ),
        ),

        //------------------------------------DropDown Button-----------------------------------------------------------
        Padding(
          padding: const EdgeInsets.only(right: 12.0),
          child: Container(
            height: 48,
            width: 140,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: tripsController.switchValue
                  ? Colors.grey.shade100
                  : Colors.white,
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(10),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: tripsController.selectedStatus,
                isExpanded: true,
                icon: const Icon(Icons.arrow_drop_down),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    tripsController.setSelectedStatus(newValue);
                  }
                },
                items: tripsController.statusFilters
                    .map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: CommonText(
                      text: value,
                      fontSize: 12,
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
