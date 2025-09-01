import 'package:get/get.dart';
import 'package:habo/modules/edit_habit/edit_habit_binding.dart';
import 'package:habo/modules/edit_habit/edit_habit_page.dart';
import 'package:habo/modules/habits/habits_binding.dart';
import 'package:habo/modules/habits/habits_page.dart';
import 'package:habo/modules/onboarding/onboarding_binding.dart';
import 'package:habo/modules/onboarding/onboarding_page.dart';
import 'package:habo/modules/settings/settings_binding.dart';
import 'package:habo/modules/settings/settings_page.dart';
import 'package:habo/modules/splash/splash_binding.dart';
import 'package:habo/modules/splash/splash_page.dart';
import 'package:habo/modules/statistics/statistics_binding.dart';
import 'package:habo/modules/statistics/statistics_page.dart';

part 'app_routes.dart';

abstract class AppPages {
  static const initial = AppRoutes.splashPage;

  static final routes = <GetPage>[
    // 主页
    GetPage(
      name: AppRoutes.mainPage,
      page: () => const HabitsPage(),
      binding: HabitsBinding(),
    ),
    // 关于页面
    GetPage(
      name: AppRoutes.splashPage,
      page: () => const SplashPage(),
      binding: SplashBinding(),
    ),
    // 编辑新增页面
    GetPage(
      name: AppRoutes.editHabitPage,
      page: () => const EditHabitPage(),
      binding: EditHabitBinding(),
    ),
    // 分析页面
    GetPage(
      name: AppRoutes.statisticsPage,
      page: () => const StatisticsPage(),
      binding: StatisticsBinding(),
    ),
    // 引导页面
    GetPage(
      name: AppRoutes.onboardingPage,
      page: () => const OnboardingPage(),
      binding: OnboardingBinding(),
    ),
    // 设置页面
    GetPage(
      name: AppRoutes.settingPage,
      page: () => const SettingsPage(),
      binding: SettingsBinding(),
    ),
  ];
}
