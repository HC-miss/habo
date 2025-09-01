import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habo/core/generated/l10n/app_localizations.dart';
import 'package:habo/core/values/colors.dart';
import 'package:habo/core/values/types.dart';
import 'package:habo/data/model/habit_model.dart';
import 'package:habo/data/model/hive/hive_event.dart';
import 'package:habo/data/service/setting_service.dart';
import 'package:habo/modules/habits/widgets/habit_header.dart';
import 'package:habo/modules/habits/widgets/one_day.dart';
import 'package:habo/modules/habits/widgets/one_day_button.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class HabitItem extends StatefulWidget {
  final HabitModel habit;

  const HabitItem({super.key, required this.habit});

  @override
  State<HabitItem> createState() => HabitItemState();
}

class HabitItemState extends State<HabitItem> {
  @override
  void initState() {
    super.initState();
    _updateLastStreak();
  }

  // 连续达成天数相关状态
  bool _orangeStreak = false;
  bool _streakVisible = false;
  // 日历显示格式相关状态
  CalendarFormat _calendarFormat = CalendarFormat.week;
  bool _showMonth = false;
  String _actualMonth = '';

  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();
  SettingService settingService = SettingService.to;

  SplayTreeMap<DateTime, HiveEvent> get events {
    return widget.habit.events;
  }

  void refresh() {
    setState(() {
      _updateLastStreak();
    });
  }

  // 更新连续完成天数
  _updateLastStreak() {
    if (widget.habit.habit.twoDayRule == true) {
      _updateLastStreakTwoDay();
    } else {
      _updateLastStreakNormal();
    }
  }

  /// 用于计算习惯追踪中的连续完成天数（streak）：
  /// _updateLastStreakNormal
  /// 从最后一天开始向前遍历，统计连续完成（DayType.check）的天数，
  /// 跳过未完成（fail）和清除（clear）状态，若间隔超过1天则中断。
  /// 最终更新可见连续天数及习惯对象中的 streak 值
  _updateLastStreakNormal() {
    int inStreak = 0;
    var checkDayKey = events.lastKey();
    var lastDayKey = events.lastKey();

    while (events[checkDayKey] != null &&
        events[checkDayKey]!.dayType != DayType.fail) {
      if (events[checkDayKey]!.dayType != DayType.clear) {
        if (events[lastDayKey]!.dayType != DayType.clear &&
            lastDayKey!.difference(checkDayKey!).inDays > 1) {
          break;
        }
        lastDayKey = checkDayKey;
      }

      if (events[checkDayKey]!.dayType == DayType.check) inStreak++;
      checkDayKey = events.lastKeyBefore(checkDayKey!);
    }

    _streakVisible = (inStreak >= 2);

    widget.habit.streak = inStreak;
  }

  /// 用于计算习惯追踪中的连续完成天数（streak）：
  /// _updateLastStreakTwoDay
  /// 类似上一函数，但会先跳过结尾的 clear 状态，再进行统计，
  /// 并额外处理失败（fail）状态逻辑，支持更复杂的连续性判断，
  /// 同时设置 _orangeStreak 标志
  _updateLastStreakTwoDay() {
    int inStreak = 0;
    var trueLastKey = events.lastKey();

    while (events[trueLastKey] != null &&
        events[trueLastKey]!.dayType == DayType.clear) {
      trueLastKey = events.lastKeyBefore(trueLastKey!);
    }

    var checkDayKey = trueLastKey;
    var lastDayKey = trueLastKey;
    DayType lastDay = DayType.check;

    while (events[checkDayKey] != null) {
      if (events[checkDayKey]!.dayType != DayType.clear) {
        if (events[checkDayKey]!.dayType == DayType.fail &&
            (lastDay != DayType.check && lastDay != DayType.clear)) {
          break;
        }

        if (events[lastDayKey]!.dayType != DayType.clear &&
            lastDayKey!.difference(checkDayKey!).inDays > 1) {
          break;
        }
        lastDayKey = checkDayKey;
      }

      lastDay = events[checkDayKey]!.dayType;
      if (events[checkDayKey]!.dayType == DayType.check) inStreak++;
      checkDayKey = events.lastKeyBefore(checkDayKey!);
    }

    _streakVisible = (inStreak >= 2);

    widget.habit.streak = inStreak;
    _orangeStreak =
        (events[trueLastKey] != null &&
        events[trueLastKey]!.dayType == DayType.fail);
  }

  reloadMonth(DateTime selectedDay) {
    _showMonth = (_calendarFormat == CalendarFormat.month);
    // 格式化年月显示
    _actualMonth = DateFormat(
      'yMMMM',
      Get.locale?.languageCode,
    ).format(selectedDay).capitalize!;
  }

  // 日历显示格式切换
  _onFormatChanged(CalendarFormat format) {
    if (_calendarFormat != format) {
      setState(() {
        _calendarFormat = format;
        reloadMonth(_selectedDay);
      });
    }
  }

  List<HiveEvent> _getEventsForDay(DateTime day) {
    HiveEvent? event = events[day];
    // 这里应该是事件列表的，但是由于我每天最多只有一个事件，所以写成这样
    return event != null ? [event] : [];
  }

  setSelectedDay(DateTime selectedDay) {
    if (!isSameDay(_selectedDay, selectedDay)) {
      setState(() {
        _selectedDay = selectedDay;
        _focusedDay = selectedDay;
        reloadMonth(selectedDay);
      });
    }
  }

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    setSelectedDay(selectedDay);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 头部 用于显示习惯、编辑按钮以及连续天数
          HabitHeader(
            habitModel: widget.habit,
            streakVisible: _streakVisible,
            orangeStreak: _orangeStreak,
          ),

          // 显示当前年月份
          if (_showMonth && settingService.settingData.value.showMonthName)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: Text(_actualMonth),
            ),

          // 显示日历组件
          TableCalendar(
            locale: Get.locale?.languageCode,
            focusedDay: _focusedDay,
            firstDay: DateTime(2000),
            lastDay: DateTime.now(),
            currentDay: DateTime.now(),
            calendarFormat: _calendarFormat,
            headerVisible: false,
            daysOfWeekVisible: false,
            eventLoader: _getEventsForDay,
            availableCalendarFormats: {
              CalendarFormat.month:
                  AppLocalizations.of(context)?.month ?? 'Month',
              CalendarFormat.week: AppLocalizations.of(context)?.week ?? 'Week',
            },
            startingDayOfWeek: settingService.settingData.value.weekStart,
            onFormatChanged: _onFormatChanged,
            onPageChanged: setSelectedDay,
            onDaySelected: _onDaySelected,
            calendarBuilders: CalendarBuilders(
              defaultBuilder: (context, date, _) {
                return OneDayButton(
                  id: widget.habit.id,
                  date: date,
                  parent: this,
                  callback: refresh,
                  color: Theme.of(context).colorScheme.primaryContainer,
                  event: widget.habit.events[date],
                );
              },
              todayBuilder: (context, date, _) {
                return OneDayButton(
                  id: widget.habit.id,
                  date: date,
                  parent: this,
                  callback: refresh,
                  color: Theme.of(context).colorScheme.primaryContainer,
                  event: widget.habit.events[date],
                );
              },
              disabledBuilder: (context, date, _) {
                return OneDay(
                  date: date,
                  color: Theme.of(context).colorScheme.secondaryContainer,
                  child: Text(
                    date.day.toString(),
                    style: TextStyle(
                      color: (date.weekday > 5) ? Colors.red.shade300 : null,
                    ),
                  ),
                );
              },
              outsideBuilder: (context, date, _) {
                return OneDay(
                  date: date,
                  color: Theme.of(context).colorScheme.secondaryContainer,
                  child: Text(
                    date.day.toString(),
                    style: TextStyle(
                      color: (date.weekday > 5) ? Colors.red.shade300 : null,
                    ),
                  ),
                );
              },
              markerBuilder: (context, date, events) {
                if (events.isNotEmpty) {
                  return _buildEventsMarker(date, events.first as HiveEvent);
                }
                return null;
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEventsMarker(DateTime date, HiveEvent events) {
    Icon icon;
    Color color;

    switch (events.dayType) {
      case DayType.check:
        icon = const Icon(Icons.check, color: Colors.white);
        color = settingService.settingData.value.checkColor;
        break;
      case DayType.fail:
        icon = const Icon(Icons.close, color: Colors.white);
        color = settingService.settingData.value.failColor;
        break;
      default:
        icon = const Icon(Icons.last_page, color: Colors.white);
        color = settingService.settingData.value.skipColor;
        break;
    }

    // 通过IgnorePointer 来忽略点击事件 避免阻挡Dropdown组件
    return IgnorePointer(
      child: Center(
        child: AspectRatio(
          aspectRatio: 1,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (events.dayType != DayType.clear)
                Container(
                  margin: const EdgeInsets.all(4.0),
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: icon,
                ),

              if (events.comment.isNotEmpty)
                Container(
                  alignment: const Alignment(1.0, 1.0),
                  padding: const EdgeInsets.fromLTRB(0, 0, 5.0, 2.0),
                  child: Material(
                    borderRadius: BorderRadius.circular(15.0),
                    elevation: 1,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColors.orange,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
