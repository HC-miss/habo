import 'package:flutter/material.dart';
import 'package:habo/core/values/colors.dart';
import 'package:habo/core/values/types.dart';
import 'package:hive_ce/hive.dart';
import 'package:table_calendar/table_calendar.dart';

/// HiveSetting 类用于存储和管理应用的设置信息。
///
/// 该类继承自 HiveObject，支持持久化存储到 Hive 数据库中。
/// 包含主题、周起始日、每日提醒时间、颜色配置等设置项。
class HiveSetting extends HiveObject {
  /// 应用主题设置
  Themes theme;

  /// 周视图起始日设置
  StartingDayOfWeek weekStart;

  /// 每日提醒时间
  TimeOfDay dailyNotTime;

  /// 是否显示每日提醒
  bool showDailyNot;

  /// 是否启用音效
  bool soundEffects;

  /// 是否在日历中显示月份名称
  bool showMonthName;

  /// 是否已查看引导页
  bool seenOnboarding;

  /// 完成状态的颜色
  Color checkColor;

  /// 失败状态的颜色
  Color failColor;

  /// 跳过状态的颜色
  Color skipColor;

  /// 构造函数，初始化所有设置项的默认值
  ///
  /// [theme] 应用主题，默认为设备主题
  /// [weekStart] 周起始日，默认为周一
  /// [dailyNotTime] 每日提醒时间，默认为20:00
  /// [showDailyNot] 是否显示每日提醒，默认为true
  /// [soundEffects] 是否启用音效，默认为true
  /// [showMonthName] 是否显示月份名称，默认为true
  /// [seenOnboarding] 是否已查看引导页，默认为false
  /// [checkColor] 完成状态颜色，默认为AppColors.primary
  /// [failColor] 失败状态颜色，默认为AppColors.red
  /// [skipColor] 跳过状态颜色，默认为AppColors.skip
  HiveSetting({
    this.theme = Themes.device,
    this.weekStart = StartingDayOfWeek.monday,
    this.dailyNotTime = const TimeOfDay(hour: 20, minute: 0),
    this.showDailyNot = true,
    this.soundEffects = true,
    this.showMonthName = true,
    this.seenOnboarding = false,
    this.checkColor = AppColors.primary,
    this.failColor = AppColors.red,
    this.skipColor = AppColors.skip,
  });

  /// 从JSON数据创建HiveSetting实例
  ///
  /// [json] 包含设置信息的JSON映射
  /// 返回使用JSON数据初始化的HiveSetting实例
  factory HiveSetting.fromJson(Map<String, dynamic> json) {
    // 解析提醒时间字符串为TimeOfDay对象
    return HiveSetting(
      theme: Themes.values[json['theme']],
      weekStart: StartingDayOfWeek.values[json['weekStart']],
      dailyNotTime: TimeOfDay(
        hour: int.parse(json['notTime'].split(':')[0]),
        minute: int.parse(json['notTime'].split(':')[1]),
      ),
      showDailyNot: json['showDailyNot'],
      soundEffects: json['soundEffects'],
      showMonthName: json['showMonthName'],
      seenOnboarding: json['seenOnboarding'],
      checkColor: Color(json['checkColor']),
      failColor: Color(json['failColor']),
      skipColor: Color(json['skipColor']),
    );
  }

  /// 将设置信息转换为JSON格式
  ///
  /// 返回包含所有设置信息的JSON映射
  Map<String, dynamic> toJson() =>
      {
        'theme': theme.index,
        'weekStart': weekStart.index,
        'notTime':
        '${dailyNotTime.hour.toString().padLeft(2, '0')}:${dailyNotTime.minute
            .toString().padLeft(2, '0')}',
        'showDailyNot': showDailyNot,
        'soundEffects': soundEffects,
        'showMonthName': showMonthName,
        'seenOnboarding': seenOnboarding,
        'checkColor': checkColor.value,
        'failColor': failColor.value,
        'skipColor': skipColor.value,
      };
}
