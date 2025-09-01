import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habo/core/generated/l10n/app_localizations.dart';
import 'package:habo/core/values/colors.dart';
import 'package:habo/core/values/types.dart';
import 'package:habo/data/model/hive/hive_event.dart';
import 'package:habo/data/service/setting_service.dart';
import 'package:habo/modules/habits/habits_controller.dart';
import 'package:table_calendar/table_calendar.dart';

import 'habit_item.dart';
import 'in_button.dart';

class OneDayButton extends StatelessWidget {
  final int id;
  final DateTime date;
  final Color? color;
  final Widget? child;
  final HabitItemState parent;
  final void Function() callback;
  final HiveEvent? event;

  const OneDayButton({
    super.key,
    required this.id,
    required this.date,
    this.color,
    this.child,
    required this.parent,
    required this.callback,
    this.event,
  });

  @override
  Widget build(BuildContext context) {
    SettingService settingService = SettingService.to;
    HabitsController habitsController = Get.find();

    List<InButton> icons = [
      InButton(
        key: const Key('Date'),
        text:
            child ??
            Text(
              date.day.toString(),
              style: TextStyle(
                color: (date.weekday > 5) ? Colors.red[300] : null,
                fontWeight: (isSameDay(date, DateTime.now()))
                    ? FontWeight.w900
                    : FontWeight.normal,
                fontSize: (isSameDay(date, DateTime.now())) ? 17 : null,
              ),
              textAlign: TextAlign.center,
            ),
      ),
      InButton(
        key: const Key('Check'),
        icon: Icon(
          Icons.check,
          color: settingService.settingData.value.checkColor,
          semanticLabel: AppLocalizations.of(context)?.check,
        ),
      ),
      InButton(
        key: const Key('Fail'),
        icon: Icon(
          Icons.close,
          color: settingService.settingData.value.failColor,
          semanticLabel: AppLocalizations.of(context)?.fail,
        ),
      ),
      InButton(
        key: const Key('Skip'),
        icon: Icon(
          Icons.last_page,
          color: settingService.settingData.value.skipColor,
          semanticLabel: AppLocalizations.of(context)?.skip,
        ),
      ),
      InButton(
        key: const Key('Comment'),
        icon: Icon(
          Icons.chat_bubble_outline,
          semanticLabel: AppLocalizations.of(context)?.note,
          color: AppColors.orange,
        ),
      ),
    ];

    // 获取当前日期的event dayType的索引
    int index = 0;
    // 获取当前日期的comment
    String comment = '';

    if (event != null) {
      if (event!.dayType != DayType.clear) {
        index = (event!.dayType.index);
      }

      if (event!.comment.isNotEmpty) {
        comment = event!.comment;
      }
    }

    return Center(
      child: AspectRatio(
        aspectRatio: 1,
        child: Container(
          margin: const EdgeInsets.all(4),
          child: Material(
            color: color,
            borderRadius: BorderRadius.circular(10),
            elevation: 2,
            shadowColor: Theme.of(context).shadowColor,
            child: Container(
              alignment: Alignment.center,
              // 注：DropdownButton 必须放到一个 Material 组件内，否则会报错
              child: DropdownButton<InButton>(
                // 移除默认按钮以及下划线
                iconSize: 0,
                underline: const SizedBox(),
                elevation: 3,
                alignment: Alignment.center,
                dropdownColor: Theme.of(context).colorScheme.primaryContainer,
                items: icons.map((InButton value) {
                  bool isSelected = value.key == icons[index].key;
                  return DropdownMenuItem(
                    value: value,
                    child: isSelected && index != 0
                        ? Container(
                            decoration: BoxDecoration(
                              color: Theme.of(
                                context,
                              ).colorScheme.primary.withValues(alpha: 0.2),
                              shape: BoxShape.circle,
                            ),
                            child: value,
                          )
                        : value,
                  );
                }).toList(),
                value: icons[index],
                onChanged: (InButton? value) {
                  if (value == null) {
                    return;
                  }

                  if (value.key == const Key('Check') ||
                      value.key == const Key('Fail') ||
                      value.key == const Key('Skip')) {
                    var dayType =
                        DayType.values[icons.indexWhere(
                          (element) => element.key == value.key,
                        )];

                    // 持久化添加数据
                    HiveEvent newEvent = HiveEvent(
                      dateTime: date,
                      dayType: dayType,
                      comment: comment,
                      habitId: parent.widget.habit.id,
                    );
                    habitsController.habitRepository.addHabitEvent(newEvent);
                    // 修改内存中数据
                    parent.events[date] = newEvent;
                    // 如果是Check或者Fail则会弹通知和播放声音
                    if (value.key == const Key('Check')) {
                      habitsController.showRewardNotification(
                        date,
                        parent.widget.habit.habit,
                      );
                      settingService.playCheckSound();
                    } else {
                      if (dayType == DayType.fail) {
                        settingService.playClickSound();
                        habitsController.showSanctionNotification(
                          date,
                          parent.widget.habit.habit,
                        );
                      }
                    }
                  } else if (value.key == const Key('Comment')) {
                    showCommentDialog(context, index, comment);
                  } else {
                    // 选择Date 其实就是DayType.clear
                    if (comment.isNotEmpty) {
                      HiveEvent newEvent = HiveEvent(
                        dateTime: date,
                        dayType: DayType.clear,
                        comment: comment,
                        habitId: parent.widget.habit.id,
                      );
                      habitsController.habitRepository.addHabitEvent(newEvent);
                      parent.events[date] = newEvent;
                    } else {
                      // 删除event
                      habitsController.habitRepository.deleteHabitEventByKey(
                        parent.widget.habit.id,
                        date,
                      );
                      parent.events.remove(date);
                    }
                  }

                  callback();
                },
                onTap: () {
                  parent.setSelectedDay(date);
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  showCommentDialog(BuildContext context, int index, String comment) {
    debugPrint('showCommentDialog');

    TextEditingController commentController = TextEditingController(
      text: comment,
    );

    AwesomeDialog(
      context: context,
      dialogBackgroundColor: Theme.of(context).colorScheme.primaryContainer,
      dialogType: DialogType.noHeader,
      animType: AnimType.bottomSlide,
      btnCancelColor: Colors.grey,
      btnOkColor: AppColors.primary,
      btnOkText: AppLocalizations.of(context)?.save ?? 'Save',
      btnCancelText: AppLocalizations.of(context)?.close ?? 'Close',
      btnCancelOnPress: () {},
      btnOkOnPress: () {
        HabitsController habitsController = Get.find();
        // 持久化添加数据
        HiveEvent newEvent = HiveEvent(
          dateTime: date,
          dayType: DayType.values[index],
          comment: commentController.text,
          habitId: parent.widget.habit.id,
        );
        habitsController.habitRepository.addHabitEvent(newEvent);
        // 修改内存中数据
        parent.events[date] = newEvent;
        callback();
      },
      body: Column(
        children: [
          Text(AppLocalizations.of(context)?.note ?? 'Note'),
          TextField(
            controller: commentController,
            autofocus: true,
            maxLines: 5,
            showCursor: true,
            textAlignVertical: TextAlignVertical.bottom,
            decoration: InputDecoration(
              hintText:
                  AppLocalizations.of(context)?.yourCommentHere ??
                  'Your note here',
              hintStyle: TextStyle(color: Colors.grey.withAlpha(150)),
              contentPadding: const EdgeInsets.all(11),
              border: InputBorder.none,
            ),
          ),
        ],
      ),
    ).show();
  }
}
