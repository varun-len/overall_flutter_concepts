import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interns_overall_test/framework/controller/trips_controller.dart';
import 'package:interns_overall_test/ui/utils/widgets/common_text.dart';

class CommonHeader extends ConsumerStatefulWidget {
  const CommonHeader({super.key});

  @override
  ConsumerState<CommonHeader> createState() => _CommonHeaderState();
}

class _CommonHeaderState extends ConsumerState<CommonHeader> {
  @override
  Widget build(BuildContext context) {
    final tripsController=ref.watch(tripsControllerProvider);
    return  Row(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20.0),
          child: Row(
            children: [
              SizedBox(
                width: 50,
              ),

              //-------------------------------Switch Status-------------------------------
              CommonText(text: tripsController.status,fontSize: 18,),

              //=-----------------------Switch--------------------------------
              Transform.scale(
                scale: 0.8,
                child: Switch(
                  value: tripsController.switchValue,
                  onChanged: (val) {
                    tripsController.toggleSwitchValue();
                  },
                ),
              ),
            ],
          ),
        ),
        const Spacer(),
        if (!tripsController.switchValue) ...[
          //------------------------------Delete Button----------------------------------------------
          IconButton(
            onPressed: () => tripsController.deleteLocalData(),
            icon: const Icon(Icons.delete_sweep_outlined, size: 28),
          ),
          const SizedBox(width: 20),

          //--------------------------------Add Button--------------------------------------------
          GestureDetector(
            onTap: () => tripsController.syncData(context),
            child: const CircleAvatar(
              radius: 18,
              backgroundColor: Colors.blueAccent,
              child: Icon(Icons.add, size: 24, color: Colors.white),
            ),
          ),
          const SizedBox(width: 50),
        ],
      ],
    );
  }
}
