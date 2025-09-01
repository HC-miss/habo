import 'dart:io';

import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habo/core/generated/l10n/app_localizations.dart';
import 'package:habo/core/values/colors.dart';

bool platformSupportsNotifications() {
  if (kIsWeb) {
    return false;
  }
  return Platform.isAndroid || Platform.isIOS;
}

void initializeNotifications() {
  AwesomeNotifications().initialize('resource://raw/res_app_icon', [
    NotificationChannel(
      channelKey: 'app_notifications_habo',
      channelName: 'App notifications',
      channelDescription: 'Notification channel for application notifications',
      defaultColor: AppColors.primary,
      importance: NotificationImportance.Max,
      criticalAlerts: true,
    ),
    NotificationChannel(
      channelKey: 'habit_notifications_habo',
      channelName: 'Habit notifications',
      channelDescription: 'Notification channel for habit notifications',
      defaultColor: AppColors.primary,
      importance: NotificationImportance.Max,
      criticalAlerts: true,
    ),
  ], debug: true);
}

// 通过每日提醒时间重置通知
void resetAppNotificationIfMissing(TimeOfDay timeOfDay) async {
  AwesomeNotifications().listScheduledNotifications().then((notifications) {
    for (var not in notifications) {
      if (not.content?.id == 0) {
        return;
      }
    }
    setAppNotification(timeOfDay);
  });
}

void setAppNotification(TimeOfDay timeOfDay) async {
  _setupDailyNotification(
    0,
    timeOfDay,
    'Habo',
    AppLocalizations.of(Get.context!)?.doNotForgetToCheckYourHabits ??
        'Do not forget to check your habits.',
    'app_notifications_habo',
  );
}

void setHabitNotification(
  int id,
  TimeOfDay timeOfDay,
  String title,
  String desc,
) {
  _setupDailyNotification(
    id,
    timeOfDay,
    title,
    desc,
    'habit_notifications_habo',
  );
}

void disableHabitNotification(int id) {
  if (platformSupportsNotifications()) {
    AwesomeNotifications().cancel(id);
  }
}

void disableAppNotification() {
  AwesomeNotifications().cancel(0);
}

Future<void> _setupDailyNotification(
  int id,
  TimeOfDay timeOfDay,
  String title,
  String desc,
  String channel,
) async {
  if (platformSupportsNotifications()) {
    String localTimeZone = await AwesomeNotifications()
        .getLocalTimeZoneIdentifier();

    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: id,
        channelKey: channel,
        title: title,
        body: desc,
        wakeUpScreen: true,
        criticalAlert: true,
        category: NotificationCategory.Reminder,
      ),
      schedule: NotificationCalendar(
        hour: timeOfDay.hour,
        minute: timeOfDay.minute,
        second: 0,
        millisecond: 0,
        repeats: true,
        preciseAlarm: true,
        timeZone: localTimeZone,
      ),
    );
  }
}
