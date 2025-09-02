import 'package:get/get.dart';
import 'package:habo/core/utils/statistics.dart';
import 'package:habo/data/service/setting_service.dart';
import 'package:habo/modules/habits/habits_controller.dart';

import 'statistics_state.dart';

class StatisticsController extends GetxController
    with StateMixin<StatisticsState> {
  HabitsController habitsController = Get.find();

  SettingService settingService = Get.find();

  @override
  void onReady() {
    super.onReady();
    getFutureStatsData();
  }

  Future<void> getFutureStatsData() async {
    AllStatistics allStatistics = await Statistics.calculateStatistics(
      habitsController.allHabits.toList(),
    );

    if (allStatistics.habitsData.isNotEmpty) {
      change(
        StatisticsState(allStatistics: allStatistics),
        status: RxStatus.success(),
      );
    } else {
      change(
        StatisticsState(allStatistics: allStatistics),
        status: RxStatus.empty(),
      );
    }
  }
}
