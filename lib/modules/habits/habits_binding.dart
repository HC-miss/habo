import 'package:get/get.dart';

import 'habits_controller.dart';

class HabitsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HabitsController());
  }
}
