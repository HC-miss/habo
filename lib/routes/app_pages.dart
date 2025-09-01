import 'package:get/get.dart';
import 'package:habo/modules/edit_habit/edit_habit_binding.dart';
import 'package:habo/modules/edit_habit/edit_habit_page.dart';
import 'package:habo/modules/habits/habits_binding.dart';
import 'package:habo/modules/habits/habits_page.dart';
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
    // // 阅读页面
    // GetPage(
    //   name: AppRoutes.readerPage,
    //   page: () => const ReaderPage(),
    //   binding: ReaderBinding(),
    // ),
  ];
}
