import 'dart:collection';

import 'package:habo/core/values/types.dart';
import 'package:habo/data/model/habit_model.dart';
import 'package:habo/data/model/hive/hive_event.dart';

class StatisticsData {
  String title = '';
  int topStreak = 0;
  int actualStreak = 0;
  int checks = 0;
  int skips = 0;
  int fails = 0;
  SplayTreeMap<int, Map<DayType, List<int>>> monthlyCheck = SplayTreeMap();
}

class OverallStatisticsData {
  int checks = 0;
  int skips = 0;
  int fails = 0;
}

class AllStatistics {
  OverallStatisticsData total = OverallStatisticsData();
  List<StatisticsData> habitsData = [];
}

class Statistics {
  static Future<AllStatistics> calculateStatistics(
    List<HabitModel>? habits,
  ) async {
    AllStatistics stats = AllStatistics();

    if (habits == null) return stats;

    for (var habit in habits) {
      var stat = StatisticsData();
      stat.title = habit.habit.title;

      bool usingTwoDayRule = false;

      var lastDay = habit.events.firstKey();

      habit.events.forEach((DateTime key, HiveEvent value) {
        if (value.dayType != DayType.clear) {
          if (key.difference(lastDay!).inDays > 1) {
            stat.actualStreak = 0;
          }

          switch (value.dayType) {
            case DayType.check:
              stat.checks++;
              stat.actualStreak++;
              if (stat.actualStreak > stat.topStreak) {
                stat.topStreak = stat.actualStreak;
              }
              usingTwoDayRule = false;
              break;
            case DayType.skip:
              stat.skips++;
              if (usingTwoDayRule) {
                stat.actualStreak = 0;
              }
              break;
            case DayType.fail:
              stat.fails++;
              if (habit.habit.twoDayRule) {
                if (usingTwoDayRule) {
                  stat.actualStreak = 0;
                } else {
                  usingTwoDayRule = true;
                }
              } else {
                stat.actualStreak = 0;
              }
              break;
            case DayType.clear:
              break;
          }

          generateYearIfNull(stat, key.year);

          if (value.dayType != DayType.clear) {
            stat.monthlyCheck[key.year]![value.dayType]![key.month - 1]++;
          }

          lastDay = key;
        }
      });

      generateYearIfNull(stat, DateTime.now().year);
      stats.habitsData.add(stat);
      stats.total.checks += stat.checks;
      stats.total.fails += stat.fails;
      stats.total.skips += stat.skips;
    }
    return stats;
  }

  static generateYearIfNull(StatisticsData stat, int year) {
    if (stat.monthlyCheck[year] == null) {
      stat.monthlyCheck[year] = {
        DayType.check: List.filled(12, 0),
        DayType.skip: List.filled(12, 0),
        DayType.fail: List.filled(12, 0),
      };
    }
  }
}
