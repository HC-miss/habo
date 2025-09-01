import 'dart:collection';

import 'package:habo/data/model/hive/hive_event.dart';
import 'package:habo/data/model/hive/hive_habit.dart';

class HabitModel {
  // 当前习惯的ID
  int get id => habit.id;

  /// 当前习惯对象
  HiveHabit habit;

  /// 习惯事件记录，以日期时间为键，事件为值的映射(每个日期只会有一个事件)
  SplayTreeMap<DateTime, HiveEvent> events;

  /// 当前连续完成天数
  int streak;

  HabitModel({required this.habit, required this.events, this.streak = 0});

  @override
  String toString() {
    return 'HabitModel{habit: $habit, events: $events, streak: $streak}';
  }

  Map<String, dynamic> toJson() {
    return {
      'habit': habit.toJson(),
      'events': events.map(
        (key, value) => MapEntry(key.toString(), value.toJson()),
      ),
      'streak': streak,
    };
  }

  factory HabitModel.fromJson(Map<String, dynamic> json) {
    final habit = HiveHabit.fromJson(json['habit'] as Map<String, dynamic>);

    final eventsJson = json['events'] as Map<String, dynamic>;
    final events = SplayTreeMap<DateTime, HiveEvent>();
    eventsJson.forEach((key, value) {
      events[DateTime.parse(key)] = HiveEvent.fromJson(
        value as Map<String, dynamic>,
      );
    });

    return HabitModel(
      habit: habit,
      events: events,
      streak: json['streak'] as int,
    );
  }
}
