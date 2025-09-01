import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'statistics_controller.dart';

class StatisticsPage extends StatelessWidget {
  const StatisticsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<StatisticsController>();
    final state = Get.find<StatisticsController>().state;

    return Container();
  }
}
