import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_file_dialog/flutter_file_dialog.dart';
import 'package:get/get.dart';
import 'package:habo/core/theme/app_theme.dart';
import 'package:habo/core/utils/backup.dart';
import 'package:habo/core/utils/notifications.dart';
import 'package:habo/core/values/types.dart';
import 'package:habo/data/model/habit_model.dart';
import 'package:habo/data/model/hive/hive_event.dart';
import 'package:habo/data/model/hive/hive_habit.dart';
import 'package:habo/data/repositories/habit_repository.dart';
import 'package:habo/data/service/setting_service.dart';
import 'package:habo/modules/habits/habits_controller.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:url_launcher/url_launcher.dart';

import 'settings_state.dart';

class SettingsController extends GetxController {
  final SettingsState state = SettingsState();

  HabitRepository habitRepository = HabitRepository();
  SettingService settingService = SettingService.to;

  bool get platformSupportsNotify => platformSupportsNotifications();

  late PackageInfo packageInfo;

  @override
  void onInit() async {
    super.onInit();
    packageInfo = await PackageInfo.fromPlatform();
  }

  handleChangeTheme(BuildContext context, Themes? theme) {
    if (theme == null) {
      return;
    }
    // 改变主题
    settingService.settingData.update((setting) {
      setting!.theme = theme;
    });

    // 改变主题
    final isDark = MediaQuery.of(context).platformBrightness == Brightness.dark;
    if (theme == Themes.device) {
      Get.changeTheme(isDark ? AppTheme.darkTheme : AppTheme.lightTheme);
    } else {
      if (theme == Themes.light) {
        Get.changeTheme(AppTheme.lightTheme);
      } else if (theme == Themes.dark) {
        Get.changeTheme(AppTheme.darkTheme);
      } else if (theme == Themes.oled) {
        Get.changeTheme(AppTheme.oledTheme);
      }
    }
  }

  handleChangeStartingDayOfWeek(StartingDayOfWeek? value) {
    if (value == null) {
      return;
    }
    // 每周开始日期
    settingService.settingData.update((setting) {
      setting!.weekStart = value;
    });
  }

  handleChangeShowDailyNot(bool value) {
    // 调整是否显示每日提示
    settingService.settingData.update((setting) {
      setting!.showDailyNot = value;
    });
    // 重置系统每日通知
    settingService.resetAppNotification();
  }

  // 调整是否有提示音
  handleChangeSoundEffects(bool value) {
    settingService.settingData.update((setting) {
      setting!.soundEffects = value;
    });
  }

  handleChangeShowMonthName(bool value) {
    settingService.settingData.update((setting) {
      setting!.showMonthName = value;
    });
  }

  handleChangeColor(String field, Color color) {
    settingService.settingData.update((setting) {
      switch (field) {
        case 'checkColor':
          setting!.checkColor = color;
          break;
        case 'failColor':
          setting!.failColor = color;
          break;
        case 'skipColor':
          setting!.failColor = color;
          break;
      }
    });
  }

  // 查看条款以及细则
  handleLaunchUrl(String _) async {
    String url = 'https://lvmo.work';

    // switch (_type) {
    //   case 'termsAndConditions':
    //     url = 'https://lvmo.work/terms.html';
    //     break;
    //   case 'privacyPolicy':
    //     url = 'https://lvmo.work/terms.html';
    //     break;
    //   case 'disclaimer':
    //     url = 'https://lvmo.work/privacy.html';
    //     break;
    //   case 'sourceCode':
    //     url = 'https://lvmo.work/license.html';
    //     break;
    //   case 'buyMeACoffee':
    //     url = 'https://lvmo.work/about.html';
    //     break;
    //   default:
    //     url = 'https://lvmo.work/terms.html';
    //     break;
    // }

    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  // 备份
  Future<bool> handleBackup() async {
    // 直接从内存里面读
    try {
      HabitsController habitsController = Get.find();
      final file = await Backup.writeBackup(
        habitsController.allHabits.toList(),
      );

      if (Platform.isAndroid || Platform.isIOS) {
        final params = SaveFileDialogParams(
          sourceFilePath: file.path,
          mimeTypesFilter: ['application/json'],
        );
        await FlutterFileDialog.saveFile(params: params);
      } else {
        final outputFile = await FilePicker.platform.saveFile(
          dialogTitle: '',
          type: FileType.custom,
          allowedExtensions: ['json'],
          fileName: Backup.filename,
        );
        if (outputFile != null) {
          await file.copy(outputFile);
        }
      }
    } catch (e) {
      return false;
    }
    return true;
  }

  // 恢复
  Future<bool> handleLoadBackup() async {
    try {
      HabitsController habitsController = Get.find();
      final String? filePath;
      if (Platform.isAndroid || Platform.isIOS) {
        const params = OpenFileDialogParams(
          fileExtensionsFilter: ['json'],
          mimeTypesFilter: ['application/json'],
        );
        filePath = await FlutterFileDialog.pickFile(params: params);
      } else {
        filePath = (await FilePicker.platform.pickFiles(
          type: FileType.custom,
          allowedExtensions: ['json'],
          allowMultiple: false,
          withReadStream: Platform.isLinux,
        ))?.files.first.path;
      }
      if (filePath == null) {
        return true;
      }
      final json = await Backup.readBackup(filePath);
      List<HabitModel> habits = [];
      jsonDecode(json).forEach((element) {
        habits.add(HabitModel.fromJson(element));
      });

      await handleRestoreHive(habits);
      // 删除所有通知
      removeNotifications(habits);
      // 重新初始化数据
      await habitsController.habitDataInit();
      // 重置所有通知
      habitsController.resetNotifications();
    } catch (e) {
      return false;
    }
    return true;
  }

  // 删除所有通知
  removeNotifications(List<HabitModel> habits) {
    for (var element in habits) {
      disableHabitNotification(element.id);
    }
  }

  // 清空数据 并重写
  Future<bool> handleRestoreHive(List<HabitModel> habits) async {
    try {
      await habitRepository.clearAll();
      List<HiveHabit> allHabits = [];
      List<HiveEvent> allEvents = [];
      for (var habitModelItem in habits) {
        allHabits.add(habitModelItem.habit);
        allEvents.addAll(habitModelItem.events.values);
      }
      await Future.wait([
        habitRepository.batchAddHabit(allHabits),
        habitRepository.batchAddEvent(allEvents),
      ]);
    } catch (e) {
      return false;
    }
    return true;
  }
}
