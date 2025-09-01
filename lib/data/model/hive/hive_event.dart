import 'package:habo/core/values/types.dart';
import 'package:hive_ce/hive.dart';
import 'package:intl/intl.dart';

class HiveEvent extends HiveObject {
  final int habitId;

  // 创建时间 dateTime 作为key 便于查找
  final DateTime dateTime;
  final DayType dayType;
  final String comment;

  HiveEvent({
    required this.habitId,
    required this.dateTime,
    required this.dayType,
    required this.comment,
  });

  @override
  String toString() {
    // 格式化日期格式为 yyyy-MM-dd
    String formattedDate = DateFormat('yyyy-MM-dd').format(dateTime);
    return 'HiveEvent(habitId: $habitId, dateTime: $formattedDate, dayType: $dayType, comment: $comment)';
  }

  Map<String, dynamic> toJson() {
    return {
      'habitId': habitId,
      'dateTime': dateTime.toIso8601String(),
      'dayType': dayType.index,
      'comment': comment,
    };
  }

  factory HiveEvent.fromJson(Map<String, dynamic> json) {
    return HiveEvent(
      habitId: json['habitId'],
      dateTime: DateTime.parse(json['dateTime'] as  String),
      dayType: DayType.values[json['dayType'] as int],
      comment: json['comment'],
    );
  }
}
