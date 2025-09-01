import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habo/core/generated/l10n/app_localizations.dart';
import 'package:habo/core/values/colors.dart';
import 'package:habo/data/model/habit_model.dart';
import 'package:habo/modules/habits/habits_controller.dart';

class HabitHeader extends GetView<HabitsController> {
  final HabitModel habitModel;
  final bool streakVisible;
  final bool orangeStreak;

  const HabitHeader({
    super.key,
    required this.habitModel,
    required this.streakVisible,
    required this.orangeStreak,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // 标题
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 3.0),
            child: Text(
              habitModel.habit.title,
              style: const TextStyle(fontSize: 20),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        // 修改
        IconButton(
          onPressed: () {
            controller.handleHabitHeaderPressed(habitModel.habit);
          },
          // 限制宽高
          constraints: const BoxConstraints(
            minWidth: 36,
            minHeight: 36,
            maxHeight: 48,
          ),
          icon: Icon(
            Icons.edit_outlined,
            semanticLabel: AppLocalizations.of(context)?.modify,
          ),
          tooltip: AppLocalizations.of(context)?.modify,
          color: Colors.grey,
        ),
        Padding(
          padding: const EdgeInsets.only(right: 3.0),
          child: Visibility(
            visible: streakVisible,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: orangeStreak ? AppColors.orange : AppColors.primary,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0x21000000),
                    offset: Offset.fromDirection(1, 3),
                    blurRadius: 4,
                  ),
                ],
                border: Border.all(
                  color: orangeStreak ? AppColors.orange : AppColors.primary,
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                '${habitModel.streak}',
                style: const TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
