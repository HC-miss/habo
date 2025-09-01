import 'dart:collection';

import 'package:collection/collection.dart';
import 'package:habo/core/values/hvie_box.dart';
import 'package:habo/data/model/habit_model.dart';
import 'package:habo/data/model/hive/hive_event.dart';
import 'package:habo/data/model/hive/hive_habit.dart';
import 'package:hive_ce/hive.dart';

class HabitRepository {
  Box<HiveHabit> habitsBox = Hive.box(HiveBoxes.habit);
  Box<HiveEvent> eventBox = Hive.box(HiveBoxes.event);

  Future<List<HabitModel>> getHabits() async {
    var eventsGroupMap = groupBy(
      eventBox.values,
      (HiveEvent event) => event.habitId,
    );

    // 获取所有习惯 根据positon排序
    var allHabits = habitsBox.values.sortedBy((habit) => habit.position).map((
      habit,
    ) {
      // 获取该习惯的event
      var habitEvents = eventsGroupMap[habit.id] ?? [];
      var events = SplayTreeMap<DateTime, HiveEvent>();
      for (var event in habitEvents) {
        events[event.dateTime] = event;
      }
      return HabitModel(habit: habit, events: events, streak: 0);
    });
    return allHabits.toList();
  }

  // 新增 Habit
  Future<void> addHabit(HiveHabit habit) async {
    // habitsBox.
    await habitsBox.add(habit);
  }

  // 删除 Habit
  Future<void> deleteHabit(HiveHabit habit) async {
    await habitsBox.delete(habit.key);
  }

  // 删除 Habit Event
  Future<void> deleteHabitEventByKey(int habitId, DateTime dateTime) async {
    await habitsBox.delete("${habitId.toString()}_$dateTime}");
  }

  // 新增 Habit Event
  Future<void> addHabitEvent(HiveEvent event) async {
    await eventBox.put("${event.habitId.toString()}_${event.dateTime}", event);
  }

  // 当前习惯的总数
  int getHabitCount() {
    return habitsBox.length;
  }

  // 清空所有数据
  Future<void> clearAll() async {
    await Future.wait([habitsBox.clear(), eventBox.clear()]);
  }

  // 批量添加Habit
  Future<void> batchAddHabit(List<HiveHabit> habits) async {
    await habitsBox.addAll(habits);
  }

  // 批量添加Event
  Future<void> batchAddEvent(List<HiveEvent> events) async {
    // 列表转map key为"${habitId.toString()}_$dateTime}" 值为event
    await eventBox.putAll({
      for (var event in events) "${event.habitId}_${event.dateTime}": event,
    });
  }
}
