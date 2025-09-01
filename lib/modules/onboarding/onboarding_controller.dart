import 'package:get/get.dart';
import 'package:habo/data/service/setting_service.dart';

import 'onboarding_state.dart';

class OnboardingController extends GetxController {
  final OnboardingState state = OnboardingState();

  SettingService get settingService => SettingService.to;

  bool get seenOnboarding => settingService.settingData.value.seenOnboarding;

  handleIntroDone() {
    if (seenOnboarding) {
      Get.back();
    } else {
      settingService.settingData.value.seenOnboarding = true;
    }
  }
}
