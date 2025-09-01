import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habo/core/generated/l10n/app_localizations.dart';
import 'package:habo/core/values/assets.dart';
import 'package:habo/core/values/colors.dart';
import 'package:habo/core/values/types.dart';
import 'package:habo/routes/app_pages.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import 'settings_controller.dart';
import 'widgets/color_icon.dart';

class SettingsPage extends GetView<SettingsController> {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)?.settings ?? 'Settings'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 主题
            Obx(() {
              return ListTile(
                title: Text(AppLocalizations.of(context)?.theme ?? 'Theme'),
                trailing: DropdownButton<Themes>(
                  value: controller.settingService.settingData.value.theme,
                  items: Themes.values.map((Themes theme) {
                    return DropdownMenuItem<Themes>(
                      value: theme,
                      child: Text(
                        AppLocalizations.of(context)?.themeSelect(theme.name) ??
                            'Device',
                      ),
                    );
                  }).toList(),
                  onChanged: (Themes? theme) {
                    controller.handleChangeTheme(context, theme);
                  },
                ),
              );
            }),
            // 每周第一天
            Obx(() {
              return ListTile(
                title: Text(
                  AppLocalizations.of(context)?.firstDayOfWeek ??
                      'First Day of Week',
                ),
                trailing: DropdownButton<StartingDayOfWeek>(
                  value: controller.settingService.settingData.value.weekStart,
                  items: StartingDayOfWeek.values.map((StartingDayOfWeek week) {
                    var weekName = DateFormat(
                      'E',
                      Get.locale?.languageCode ?? 'en',
                    ).dateSymbols.WEEKDAYS[(week.index + 1) % 7].capitalize!;
                    return DropdownMenuItem<StartingDayOfWeek>(
                      value: week,
                      child: Text(weekName, textAlign: TextAlign.center),
                    );
                  }).toList(),
                  onChanged: controller.handleChangeStartingDayOfWeek,
                ),
              );
            }),

            // 通知提醒
            if (controller.platformSupportsNotify)
              ListTile(
                title: Text(
                  AppLocalizations.of(context)?.notifications ??
                      'Notifications',
                ),
                trailing: ObxValue((data) {
                  return Switch(
                    value: data.value.showDailyNot,
                    onChanged: controller.handleChangeShowDailyNot,
                  );
                }, controller.settingService.settingData),
              ),
            // 通知时间
            if (controller.platformSupportsNotify)
              Obx(() {
                return ListTile(
                  enabled:
                      controller.settingService.settingData.value.showDailyNot,
                  title: Text(
                    AppLocalizations.of(context)?.notificationTime ??
                        'Notification Time',
                  ),
                  trailing: InkWell(
                    child: Text(
                      '${controller.settingService.settingData.value.dailyNotTime.hour.toString().padLeft(2, '0')}'
                      ':'
                      '${controller.settingService.settingData.value.dailyNotTime.minute.toString().padLeft(2, '0')}',
                      style: TextStyle(
                        color:
                            controller
                                .settingService
                                .settingData
                                .value
                                .showDailyNot
                            ? null
                            : Theme.of(context).disabledColor,
                      ),
                    ),
                  ),
                );
              }),

            // 声音效果
            ListTile(
              title: Text(
                AppLocalizations.of(context)?.soundEffects ?? 'Sound Effects',
              ),
              trailing: ObxValue((data) {
                return Switch(
                  value: data.value.soundEffects,
                  onChanged: controller.handleChangeShowDailyNot,
                );
              }, controller.settingService.settingData),
            ),

            // 显示月份
            ListTile(
              title: Text(
                AppLocalizations.of(context)?.showMonthName ??
                    'Show Month Name',
              ),
              trailing: ObxValue((data) {
                return Switch(
                  value: data.value.showMonthName,
                  onChanged: controller.handleChangeShowMonthName,
                );
              }, controller.settingService.settingData),
            ),

            // 调整颜色
            ListTile(
              title: Text(
                AppLocalizations.of(context)?.setColors ?? 'Set Colors',
              ),
              trailing: Obx(() {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ColorIcon(
                      color: controller
                          .settingService
                          .settingData
                          .value
                          .checkColor,
                      icon: Icons.check,
                      defaultColor: AppColors.primary,
                      onPicked: (value) {
                        controller.handleChangeColor('checkColor', value);
                      },
                    ),
                    ColorIcon(
                      color:
                          controller.settingService.settingData.value.failColor,
                      icon: Icons.close,
                      defaultColor: AppColors.red,
                      onPicked: (value) {
                        controller.handleChangeColor('failColor', value);
                      },
                    ),
                    ColorIcon(
                      color:
                          controller.settingService.settingData.value.skipColor,
                      icon: Icons.last_page,
                      defaultColor: AppColors.skip,
                      onPicked: (value) {
                        controller.handleChangeColor('skipColor', value);
                      },
                    ),
                  ],
                );
              }),
            ),

            // 备份
            ListTile(
              title: Text(AppLocalizations.of(context)?.backup ?? 'Backup'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  MaterialButton(
                    onPressed: () {
                      controller.handleBackup().then((isSuccess) {
                        if (!isSuccess) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            showErrorMessage(
                              AppLocalizations.of(context)?.backupFailedError ??
                                  'Backup failed',
                            );
                          });
                        }
                      });
                    },
                    child: Text(
                      AppLocalizations.of(context)?.create ?? 'Create',
                      style: const TextStyle(
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),

                  const VerticalDivider(
                    thickness: 1,
                    indent: 20,
                    endIndent: 20,
                    color: Colors.grey,
                  ),

                  MaterialButton(
                    onPressed: () {
                      showRestoreDialog(context);
                    },
                    child: Text(
                      AppLocalizations.of(context)?.restore ?? 'Restore',
                      style: const TextStyle(
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 引导
            ListTile(
              title: Text(
                AppLocalizations.of(context)?.onboarding ?? 'Onboarding',
              ),
              onTap: () {
                Get.toNamed(AppRoutes.onboardingPage);
              },
            ),

            // 关于
            ListTile(
              title: Text(AppLocalizations.of(context)?.about ?? 'About'),
              onTap: () {
                showAboutDialog(
                  context: context,
                  applicationIcon: Image.asset(
                    AppAssets.imagesIcon,
                    width: 55,
                    height: 55,
                  ),
                  applicationName: controller.packageInfo.appName,
                  applicationVersion: controller.packageInfo.version,
                  applicationLegalese: '©2025 habo',
                  children: [_buildRichText(context)],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // 显示在关于页面的信息，可跳转
  RichText _buildRichText(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text:
                AppLocalizations.of(context)?.termsAndConditions ??
                'Terms and Conditions',
            style: const TextStyle(
              decoration: TextDecoration.underline,
              color: Colors.blue,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                controller.handleLaunchUrl('termsAndConditions');
              },
          ),
          const TextSpan(text: '\n'),
          TextSpan(
            style: const TextStyle(
              color: Colors.blue,
              decoration: TextDecoration.underline,
            ),
            text:
                AppLocalizations.of(context)?.privacyPolicy ?? 'Privacy Policy',
            recognizer: TapGestureRecognizer()
              ..onTap = () async {
                controller.handleLaunchUrl('privacyPolicy');
              },
          ),
          const TextSpan(text: '\n'),
          TextSpan(
            style: const TextStyle(
              color: Colors.blue,
              decoration: TextDecoration.underline,
            ),
            text: AppLocalizations.of(context)?.disclaimer ?? 'Disclaimer',
            recognizer: TapGestureRecognizer()
              ..onTap = () async {
                controller.handleLaunchUrl('disclaimer');
              },
          ),
          const TextSpan(text: '\n'),
          TextSpan(
            style: const TextStyle(
              color: Colors.blue,
              decoration: TextDecoration.underline,
            ),
            text: AppLocalizations.of(context)?.sourceCode ?? 'SourceCode',
            recognizer: TapGestureRecognizer()
              ..onTap = () async {
                controller.handleLaunchUrl('sourceCode');
              },
          ),
          const TextSpan(text: '\n\n'),
          TextSpan(
            text:
                AppLocalizations.of(context)?.ifYouWantToSupport ??
                'If you want to support me, you can buy me a coffee.',
          ),
          const TextSpan(text: '\n'),
          TextSpan(
            style: const TextStyle(
              color: Colors.blue,
              decoration: TextDecoration.underline,
            ),
            text: AppLocalizations.of(context)?.buyMeACoffee ?? 'BuyMeACoffee',
            recognizer: TapGestureRecognizer()
              ..onTap = () async {
                controller.handleLaunchUrl('buyMeACoffee');
              },
          ),
        ],
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }

  // 显示恢复对话框
  showRestoreDialog(BuildContext context) {
    AwesomeDialog(
      context: context,
      dialogBackgroundColor: Theme.of(context).colorScheme.primaryContainer,
      dialogType: DialogType.warning,
      headerAnimationLoop: false,
      animType: AnimType.bottomSlide,
      title: AppLocalizations.of(context)?.warning,
      desc: AppLocalizations.of(context)?.allHabitsWillBeReplaced,
      btnOkText: AppLocalizations.of(context)?.restore,
      btnCancelText: AppLocalizations.of(context)?.cancel,
      btnCancelColor: Colors.grey,
      btnOkColor: AppColors.primary,
      btnCancelOnPress: () {},
      btnOkOnPress: () {
        controller.handleLoadBackup().then((isSuccess) {
          if (!isSuccess) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              showErrorMessage(
                AppLocalizations.of(context)?.restoreFailedError ??
                    'Restore failed',
              );
            });
          }
        });
      },
    ).show();
  }

  showErrorMessage(String message) {
    // _scaffoldKey.currentState!.hideCurrentSnackBar();
    // _scaffoldKey.currentState!.showSnackBar(
    //   SnackBar(
    //     duration: const Duration(seconds: 3),
    //     content: Text(message),
    //     behavior: SnackBarBehavior.floating,
    //     backgroundColor: AppColors.red,
    //   ),
    // );

    Get.closeCurrentSnackbar();
    Get.snackbar(
      '',
      message,
      backgroundColor: AppColors.red,
      duration: const Duration(seconds: 3),
      borderRadius: 15,
      snackStyle: SnackStyle.FLOATING,
      icon: Icon(Icons.warning, color: AppColors.red),
      titleText: SizedBox.shrink(),
    );
  }
}
