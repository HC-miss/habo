import 'package:habo/core/utils/hive/hive_registrar.g.dart';
import 'package:habo/core/values/hvie_box.dart';
import 'package:habo/data/model/hive/hive_event.dart';
import 'package:habo/data/model/hive/hive_habit.dart';
import 'package:habo/data/model/hive/hive_setting.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

class HiveManager {
  static Future<void> init() async {
    // 初始化Hive并注册适配器 这里面默认注册了Color和TimeOfDay两个适配器
    await Hive.initFlutter();
    // registerAdapters 仅在 Hive 社区版中可用
    // 注册适配器应在 initFlutter 函数之后立即执行，
    // 并在任何其他 Hive 操作（例如 openBox）之前执行。
    // 要注册适配器，我们可以直接在 Hive 类上调用 registerAdapters 扩展。
    Hive.registerAdapters();
    // 打开盒子
    await Future.wait([
      Hive.openBox<HiveHabit>(HiveBoxes.habit),
      Hive.openBox<HiveEvent>(HiveBoxes.event),
      Hive.openBox<HiveSetting>(HiveBoxes.setting),
    ]);
  }
}
