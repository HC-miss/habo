import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habo/core/generated/l10n/app_localizations.dart';
import 'package:habo/core/utils/notifications.dart';
import 'package:habo/core/values/colors.dart';
import 'package:habo/data/model/habit_model.dart';
import 'package:habo/data/model/hive/hive_habit.dart';
import 'package:habo/data/repositories/habit_repository.dart';
import 'package:habo/data/service/setting_service.dart';
import 'package:habo/routes/app_pages.dart';
import 'package:table_calendar/table_calendar.dart';

class HabitsController extends GetxController with StateMixin {
  final HabitRepository habitRepository = HabitRepository();

  SettingService settingService = SettingService.to;

  var allHabits = <HabitModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    habitDataInit();
  }

  @override
  onReady() {
    super.onReady();
    // 如果平台支持则请求通知权限
    if (platformSupportsNotifications()) {
      showNotificationDialog();
    }
  }

  // 习惯数据初始化
  habitDataInit() async {
    allHabits.value = await habitRepository.getHabits();
    change(null, status: RxStatus.success());
  }

  // 刷新数据
  handleRefresh() async {
    change(null, status: RxStatus.loading());
    await habitDataInit();
  }

  void showNotificationDialog() {
    AwesomeNotifications().isNotificationAllowed().then((isAllowed) async {
      if (!isAllowed) {
        showRestoreDialog(Get.context!);
      } else {
        // 重置通知
        resetNotifications();
      }
    });
  }

  void showRestoreDialog(BuildContext context) {
    AwesomeDialog(
      context: context,
      dialogType: DialogType.info,
      headerAnimationLoop: false,
      animType: AnimType.bottomSlide,
      title: AppLocalizations.of(context)?.notifications ?? 'Notifications',
      desc:
          AppLocalizations.of(context)?.haboNeedsPermission ??
          'Habo needs permission to send notifications.',
      btnOkText: AppLocalizations.of(context)?.allow ?? 'Allow',
      btnCancelText: AppLocalizations.of(context)?.cancel ?? 'Cancel',
      btnCancelColor: Colors.grey,
      btnOkColor: AppColors.primary,
      btnCancelOnPress: () {},
      btnOkOnPress: () {
        AwesomeNotifications().requestPermissionToSendNotifications().then((
          value,
        ) {
          debugPrint('btnOkOnPress Is notification allowed: $value');
          resetNotifications();
          initNotifications();
        });
      },
    ).show();
  }

  // 显示奖励通知
  showRewardNotification(DateTime date, HiveHabit habitData) {
    // 如果习惯里设置了当天完成有奖励且提醒 则弹窗提醒
    if (isSameDay(date, DateTime.now()) &&
        habitData.showReward &&
        habitData.reward.isNotEmpty) {
      // ScaffoldMessenger.of(context).hideCurrentSnackBar();
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(
      //     duration: const Duration(seconds: 2),
      //     shape: RoundedRectangleBorder(
      //       borderRadius: BorderRadius.circular(15),
      //     ),
      //     content: Text(
      //       '${S.of(context).congratulationsReward}\n${widget.habitData.reward}',
      //       textAlign: TextAlign.center,
      //       style: const TextStyle(color: Colors.white),
      //     ),
      //     backgroundColor: Theme.of(context).colorScheme.primary,
      //     behavior: SnackBarBehavior.floating,
      //   ),
      // );

      Get.closeCurrentSnackbar();
      var context = Get.context!;
      Get.snackbar(
        AppLocalizations.of(context)?.successful ?? 'Successful',
        '',
        backgroundColor: Theme.of(context).colorScheme.primary,
        duration: const Duration(seconds: 2),
        borderRadius: 15,
        snackStyle: SnackStyle.FLOATING,
        icon: Icon(Icons.info, color: AppColors.primary),
        titleText: SizedBox.shrink(),
        messageText: Text(
          '${AppLocalizations.of(context)?.congratulationsReward ?? 'CongratulationsReward'}\n${habitData.reward}',
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white),
        ),
      );
    }
  }

  // 显示惩罚通知
  showSanctionNotification(DateTime date, HiveHabit habitData) {
    // 如果习惯里设置了当天未完成有惩罚且提醒 则弹窗提醒
    if (isSameDay(date, DateTime.now()) &&
        habitData.showSanction &&
        habitData.sanction.isNotEmpty) {
      // ScaffoldMessenger.of(context).hideCurrentSnackBar();
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(
      //     duration: const Duration(seconds: 2),
      //     shape: RoundedRectangleBorder(
      //       borderRadius: BorderRadius.circular(15),
      //     ),
      //     content: Text(
      //       '${S.of(context).congratulationsReward}\n${widget.habitData.reward}',
      //       textAlign: TextAlign.center,
      //       style: const TextStyle(color: Colors.white),
      //     ),
      //     backgroundColor: Theme.of(context).colorScheme.primary,
      //     behavior: SnackBarBehavior.floating,
      //   ),
      // );

      Get.closeCurrentSnackbar();
      var context = Get.context!;
      Get.snackbar(
        '',
        '',
        backgroundColor: settingService.settingData.value.failColor,
        duration: const Duration(seconds: 2),
        borderRadius: 15,
        snackStyle: SnackStyle.FLOATING,
        icon: Icon(Icons.error, color: AppColors.red),
        titleText: SizedBox.shrink(),
        messageText: Text(
          '${AppLocalizations.of(context)?.ohNoSanction ?? 'Oh no Sanction'}\n${habitData.sanction}',
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white),
        ),
      );
    }
  }

  void resetNotifications() {
    // 重置系统每日通知
    settingService.resetAppNotification();
    // 重新设置所有习惯的提醒
    for (var model in allHabits) {
      if (model.habit.notification) {
        var data = model.habit;
        setHabitNotification(data.id, data.notTime, 'Habo', data.title);
      }
    }
  }

  Future<void> handleHabitHeaderPressed(HiveHabit habit) async {
    var backResult = await Get.toNamed(
      AppRoutes.editHabitPage,
      arguments: habit,
    );

    if (backResult == null) return;

    Get.closeCurrentSnackbar();
    if (backResult == 'Deleted') {
      // 显示SnackBar 提示用户取消删除
      WidgetsBinding.instance.addPostFrameCallback((_) {
        var context = Get.context!;
        // ScaffoldMessenger.of(context).showSnackBar(
        //   SnackBar(
        //     content: Text(
        //       AppLocalizations.of(context)?.habitDeleted ?? 'Habit deleted',
        //     ),
        //     behavior: SnackBarBehavior.floating,
        //     duration: const Duration(seconds: 3),
        //     action: SnackBarAction(
        //       label: AppLocalizations.of(context)?.undo ?? 'Undo',
        //       onPressed: () {
        //         // 取消删除 重新添加进去
        //         habitRepository.addHabit(habit);
        //       },
        //     ),
        //   ),
        // );

        Get.snackbar(
          '',
          AppLocalizations.of(context)?.habitDeleted ?? 'Habit deleted',
          duration: const Duration(seconds: 3),
          icon: Icon(Icons.undo, color: AppColors.red),
          titleText: SizedBox.shrink(),
          mainButton: TextButton(
            onPressed: () {
              // 取消删除 重新添加进去
              habitRepository.addHabit(habit);
              handleRefresh();
            },
            child: Text(AppLocalizations.of(context)?.undo ?? 'Undo'),
          ),
        );
      });
    } else if (backResult == 'Edited') {
    } else if (backResult == 'Added') {}

    handleRefresh();
  }

  // handleDropdownChange(InButton? value) async {
  //   if (value == null) {
  //     return;
  //   }
  //
  //   if (value.key == const Key('Check') ||
  //       value.key == const Key('Fail') ||
  //       value.key == const Key('Skip')) {
  //     // TODO
  //     //
  //
  //     parent.events[date] = [
  //       DayType.values[icons.indexWhere(
  //             (element) => element.key == value.key,
  //       )],
  //       comment,
  //     ];
  //
  //     if (value.key == const Key('Check')) {
  //       // parent.streakVisible = true;
  //       // parent.orangeStreak = false;
  //     } else {
  //
  //     }
  //   } else if (value.key == const Key('Comment')) {
  //
  //   } else {
  //   }
  // }

  handleFloatingActionButtonPressed() async {
    // ScaffoldMessenger.of(context).hideCurrentSnackBar();
    await Get.closeCurrentSnackbar();
    var backResult = await Get.toNamed(AppRoutes.editHabitPage);
    if (backResult != null && backResult == 'Created') {
      await handleRefresh();
    }
  }

  handleReorderHabits(int oldIndex, int newIndex) async {
    var oldHabitModel = allHabits[oldIndex];
    var newHabitModel = allHabits[newIndex];
    oldHabitModel.habit.position = newIndex;
    newHabitModel.habit.position = oldIndex;
    // 更新habit的位置
    oldHabitModel.habit.save();
    newHabitModel.habit.save();
    // allHabits 排序
    allHabits.value = allHabits.sortedBy((element) => element.habit.position);
  }
}
