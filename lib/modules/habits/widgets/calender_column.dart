import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habo/modules/habits/habits_controller.dart';
import 'package:habo/modules/habits/widgets/habit_item.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

import 'calender_header.dart';
import 'empty_list_image.dart';

class CalenderColumn extends GetView<HabitsController> {
  const CalenderColumn({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 10.0),
          child: CalenderHeader(),
        ),
        Expanded(
          child: Obx(() {
            if (controller.allHabits.isEmpty) {
              return const EmptyListImage();
            }

            return ReorderableListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 120),
              onReorder: controller.handleReorderHabits,
              children: controller.allHabits
                  .map(
                    (habit) => HabitItem(key: ValueKey(habit.id), habit: habit),
                  )
                  .toList(),
            );
          }),
        ),
      ],
    );
  }
}
