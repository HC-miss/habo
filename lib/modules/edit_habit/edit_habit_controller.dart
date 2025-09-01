import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habo/core/generated/l10n/app_localizations.dart';
import 'package:habo/core/utils/notifications.dart';
import 'package:habo/core/values/colors.dart';
import 'package:habo/data/model/hive/hive_habit.dart';
import 'package:habo/data/repositories/habit_repository.dart';

class EditHabitController extends GetxController {
  final HabitRepository habitRepository = HabitRepository();

  final HiveHabit? habitData = Get.arguments == null
      ? null
      : Get.arguments as HiveHabit;

  TextEditingController titleCtr = TextEditingController();
  TextEditingController cueCtr = TextEditingController();
  TextEditingController routineCtr = TextEditingController();
  TextEditingController rewardCtr = TextEditingController();
  TextEditingController sanctionCtr = TextEditingController();
  TextEditingController accountantCtr = TextEditingController();

  bool twoDayRule = false;
  bool showReward = false;
  bool advanced = false;
  bool showSanction = false;
  var notification = false.obs;
  var notTime = TimeOfDay(hour: 12, minute: 0).obs;

  bool get isCreate => habitData == null;

  // 是否支持通知
  bool get isSupportNotification => platformSupportsNotifications();

  @override
  void onInit() {
    titleCtr.text = habitData?.title ?? '';
    cueCtr.text = habitData?.cue ?? '';
    routineCtr.text = habitData?.routine ?? '';
    rewardCtr.text = habitData?.reward ?? '';
    sanctionCtr.text = habitData?.sanction ?? '';
    accountantCtr.text = habitData?.accountant ?? '';
    twoDayRule = habitData?.twoDayRule ?? false;
    advanced = habitData?.advanced ?? false;
    showSanction = habitData?.showSanction ?? false;
    showReward = habitData?.showReward ?? false;
    notification.value = habitData?.notification ?? false;
    notTime.value = habitData?.notTime ?? TimeOfDay(hour: 12, minute: 0);
    super.onInit();
  }

  @override
  void onClose() {
    titleCtr.dispose();
    cueCtr.dispose();
    routineCtr.dispose();
    rewardCtr.dispose();
    sanctionCtr.dispose();
    accountantCtr.dispose();
    super.onClose();
  }

  Future<void> handleDeleteHabit() async {
    await habitData!.delete();
    Get.back<String>(result: "Deleted");
  }

  Future<void> handleFloatActionPressed(BuildContext context) async {
    if (titleCtr.text.isNotEmpty) {
      if (!isCreate) {
        // edit habit
        habitData!.title = titleCtr.text.toString();
        habitData!.twoDayRule = twoDayRule;
        habitData!.cue = cueCtr.text.toString();
        habitData!.routine = routineCtr.text.toString();
        habitData!.reward = rewardCtr.text.toString();
        habitData!.showReward = showReward;
        habitData!.advanced = advanced;
        habitData!.notification = notification.value;
        habitData!.notTime = notTime.value;
        habitData!.sanction = sanctionCtr.text.toString();
        habitData!.showSanction = showSanction;
        habitData!.accountant = accountantCtr.text.toString();
        habitData!.save();

        // 处理定时通知
        if (habitData!.notification) {
          setHabitNotification(
            habitData!.id,
            habitData!.notTime,
            "Habo",
            habitData!.title,
          );
        } else {
          disableHabitNotification(habitData!.id);
        }
      } else {
        // create habit
        // final key = keystore.autoIncrement();
        var habit = HiveHabit(
          // 因为没用数据库 所以这里用时间戳代表ID
          // 除非同一时间点击，否则不会冲突
          id: DateTime.timestamp().second,
          position: habitRepository.getHabitCount(),
          title: titleCtr.text.toString(),
          twoDayRule: twoDayRule,
          cue: cueCtr.text.toString(),
          routine: routineCtr.text.toString(),
          reward: rewardCtr.text.toString(),
          showReward: showReward,
          advanced: advanced,
          notification: notification.value,
          notTime: notTime.value,
          sanction: sanctionCtr.text.toString(),
          showSanction: showSanction,
          accountant: accountantCtr.text.toString(),
        );
        await habitRepository.addHabit(habit);
        // 处理定时通知
        if (notification.isTrue) {
          setHabitNotification(habit.id, habit.notTime, "Habo", habit.title);
        }
      }
      // 编辑或新增之后返回
      // 要重新排序
      Get.back<String>(result: isCreate ? "Created" : "Edited");
    } else {
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(
      //     content: Text(
      //       AppLocalizations.of(context)?.habitTitleEmptyError ??
      //           'The habit title cannot be empty.',
      //     ),
      //     behavior: SnackBarBehavior.floating,
      //     shape: RoundedRectangleBorder(
      //       borderRadius: BorderRadius.circular(15),
      //     ),
      //     duration: const Duration(seconds: 2),
      //   ),
      // );

      Get.snackbar(
        AppLocalizations.of(context)?.warning ?? 'Warning',
        AppLocalizations.of(context)?.habitTitleEmptyError ??
            'The habit title cannot be empty.',
        duration: const Duration(seconds: 3),
        borderRadius: 15,
        snackStyle: SnackStyle.FLOATING,
        icon: Icon(Icons.warning, color: AppColors.red),
        // titleText: SizedBox.shrink(),
      );
    }
  }

  void handleShowSmallTooltip(BuildContext context, String title, String desc) {
    AwesomeDialog(
      context: context,
      title: title,
      desc: desc,
      dialogType: DialogType.info,
      dialogBackgroundColor: Theme.of(context).colorScheme.primaryContainer,
      animType: AnimType.bottomSlide,
    ).show();
  }

  void handleShowAdvancedTooltip(BuildContext context) {
    AwesomeDialog(
      context: context,
      dialogBackgroundColor: Theme.of(context).colorScheme.primaryContainer,
      dialogType: DialogType.info,
      headerAnimationLoop: false,
      animType: AnimType.bottomSlide,
      body: Column(
        children: [
          Text(
            AppLocalizations.of(context)?.habitLoop ?? 'Habit Loop',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 10),
          RichText(
            text: TextSpan(
              style: DefaultTextStyle.of(context).style,
              children: [
                TextSpan(
                  text:
                      AppLocalizations.of(context)?.habitLoopDescription ??
                      'Habit Loop Description',
                ),
                const TextSpan(text: '\n\n'),
                // 提示
                TextSpan(
                  text: AppLocalizations.of(context)?.cue ?? 'Cue',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const TextSpan(text: ' '),
                TextSpan(
                  text:
                      AppLocalizations.of(context)?.cueDescription ??
                      'Cue Description',
                ),
                const TextSpan(text: '\n\n'),

                // 惯例
                TextSpan(
                  text: AppLocalizations.of(context)?.routine ?? 'Routine',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const TextSpan(text: ' '),
                TextSpan(
                  text:
                      AppLocalizations.of(context)?.routineDescription ??
                      'Routine Description',
                ),
                const TextSpan(text: '\n\n'),

                // 奖励
                TextSpan(
                  text: AppLocalizations.of(context)?.reward ?? 'Reward',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const TextSpan(text: ' '),
                TextSpan(
                  text:
                      AppLocalizations.of(context)?.rewardDescription ??
                      'Reward Description',
                ),
                const TextSpan(text: '\n'),
              ],
            ),
          ),
        ],
      ),
    ).show();
  }

  Future<void> handleSetNotificationTime(BuildContext context) async {
    if (notification.isTrue) {
      TimeOfDay? selectedTime = await showTimePicker(
        context: context,
        initialTime: notTime.value,
      );
      if (selectedTime != null) {
        notTime.value = selectedTime;
      }
    }
  }
}
