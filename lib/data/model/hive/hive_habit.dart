import 'package:flutter/material.dart';
import 'package:hive_ce/hive.dart';

/// HiveHabit类用于定义习惯数据模型，继承自HiveObject以支持Hive数据库存储
///
/// 该类包含了习惯的所有相关属性，用于习惯追踪和管理功能
class HiveHabit extends HiveObject {
  /// 习惯的唯一标识符
  int id;

  /// 习惯在列表中的显示位置
  int position;

  /// 习惯的标题名称
  String title;

  /// 是否启用两天规则（允许一天未完成的情况下第二天补做）
  bool twoDayRule;

  /// 习惯的触发提示
  String cue;

  /// 习惯的具体执行步骤
  String routine;

  /// 完成习惯后的奖励内容
  String reward;

  /// 是否显示奖励内容
  bool showReward;

  /// 是否启用高级功能
  bool advanced;

  /// 是否启用通知提醒
  bool notification;

  /// 通知提醒的时间
  TimeOfDay notTime;

  /// 未完成习惯时的惩罚内容
  String sanction;

  /// 是否显示惩罚内容
  bool showSanction;

  /// 习惯的监督人信息
  String accountant;

  /// HiveHabit构造函数，用于创建习惯对象
  ///
  /// @param id 习惯的唯一标识符
  /// @param position 习惯在列表中的显示位置
  /// @param title 习惯的标题名称
  /// @param twoDayRule 是否启用两天规则
  /// @param cue 习惯的触发提示
  /// @param routine 习惯的具体执行步骤
  /// @param reward 完成习惯后的奖励内容
  /// @param showReward 是否显示奖励内容
  /// @param advanced 是否启用高级功能
  /// @param notification 是否启用通知提醒
  /// @param notTime 通知提醒的时间
  /// @param events 习惯事件记录
  /// @param sanction 未完成习惯时的惩罚内容
  /// @param showSanction 是否显示惩罚内容
  /// @param accountant 习惯的监督人信息
  HiveHabit({
    required this.id,
    required this.position,
    required this.title,
    required this.twoDayRule,
    required this.cue,
    required this.routine,
    required this.reward,
    required this.showReward,
    required this.advanced,
    required this.notification,
    required this.notTime,
    required this.sanction,
    required this.showSanction,
    required this.accountant,
  });

  @override
  String toString() {
    return 'HiveHabit{id: $id, position: $position, title: $title';
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'position': position,
      'title': title,
      'twoDayRule': twoDayRule,
      'cue': cue,
      'routine': routine,
      'reward': reward,
      'showReward': showReward,
      'advanced': advanced,
      'notification': notification,
      'notTime': {'hour': notTime.hour, 'minute': notTime.minute},
      'sanction': sanction,
      'showSanction': showSanction,
      'accountant': accountant,
    };
  }

  factory HiveHabit.fromJson(Map<String, dynamic> json) {
    final notTimeMap = json['notTime'];

    return HiveHabit(
      id: json['id'],
      position: json['position'],
      title: json['title'],
      twoDayRule: json['twoDayRule'],
      cue: json['cue'],
      routine: json['routine'],
      reward: json['reward'],
      showReward: json['showReward'],
      advanced: json['advanced'],
      notification: json['notification'],
      notTime: TimeOfDay(
        hour: notTimeMap['hour'],
        minute: notTimeMap['minute'],
      ),
      sanction: json['sanction'],
      showSanction: json['showSanction'],
      accountant: json['accountant'],
    );
  }
}
