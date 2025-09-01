import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habo/core/generated/l10n/app_localizations.dart';
import 'package:habo/core/values/colors.dart';
import 'package:habo/widgets/text_container.dart';

import 'edit_habit_controller.dart';

class EditHabitPage extends GetView<EditHabitController> {
  const EditHabitPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: _buildBody(),
      floatingActionButton: _buildFloatingActionButton(context),
    );
  }

  Builder _buildBody() {
    return Builder(
      // 使用当前Scaffold的context
      builder: (context) {
        return SingleChildScrollView(
          child: Column(
            children: [
              // 习惯输入
              TextContainer(
                controller: controller.titleCtr,
                hint: AppLocalizations.of(context)?.exercise ?? '',
                label: AppLocalizations.of(context)?.habit ?? '',
              ),
              // 两天规则
              _buildTwoDayRule(context),

              // 进阶习惯 可折叠
              _buildAdvanceHabit(context),
            ],
          ),
        );
      },
    );
  }

  ExpansionTile _buildAdvanceHabit(BuildContext context) {
    return ExpansionTile(
      title: Padding(
        padding: const EdgeInsets.all(7.0),
        child: Text(
          AppLocalizations.of(context)?.advancedHabitBuilding ??
              'Advanced Habit Building',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      initiallyExpanded: controller.advanced,
      shape: const Border(),
      onExpansionChanged: (value) {
        controller.advanced = value;
      },
      children: [
        // 说明
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          child: RichText(
            text: TextSpan(
              // 使用Scaffold的上下文查找，如果不这样做的话会找不到，所有用默认的，默认的样式不行
              style: DefaultTextStyle.of(context).style,
              children: [
                TextSpan(
                  text:
                      AppLocalizations.of(
                        context,
                      )?.advancedHabitBuildingDescription ??
                      'Description',
                ),
                WidgetSpan(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: GestureDetector(
                      onTap: () {
                        controller.handleShowAdvancedTooltip(context);
                      },
                      child: const Icon(
                        Icons.info,
                        color: Colors.grey,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 20),
        // 提示
        TextContainer(
          controller: controller.cueCtr,
          hint: AppLocalizations.of(context)?.at7AM ?? 'at 7:00 AM',
          label: AppLocalizations.of(context)?.cue ?? 'Cue',
        ),

        // 通知提醒
        if (controller.isSupportNotification)
          ListTile(
            title: Text(
              AppLocalizations.of(context)?.notifications ?? 'Notification',
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 20),
            // ValueBuilder组件有BUG
            trailing: Obx(() {
              return Switch(
                value: controller.notification.value,
                onChanged: (bool newValue) {
                  controller.notification.value = newValue;
                },
              );
            }),
          ),
        // 通知时间
        if (controller.isSupportNotification)
          Obx(() {
            String notificationTime =
                '${controller.notTime.value.hour.toString().padLeft(2, '0')}:${controller.notTime.value.minute.toString().padLeft(2, '0')}';
            return ListTile(
              title: Text(
                AppLocalizations.of(context)?.notificationTime ??
                    'Notification Time',
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 25),
              enabled: controller.notification.value,
              trailing: InkWell(
                onTap: () async {
                  controller.handleSetNotificationTime(context);
                },
                child: Text(
                  notificationTime,
                  style: TextStyle(
                    color: controller.notification.value
                        ? null
                        : Theme.of(context).disabledColor,
                  ),
                ),
              ),
            );
          }),
        // 行为
        TextContainer(
          controller: controller.routineCtr,
          hint: AppLocalizations.of(context)?.do50PushUps ?? '50 push ups',
          label: AppLocalizations.of(context)?.routine ?? 'Routine',
        ),
        // 奖励
        TextContainer(
          controller: controller.rewardCtr,
          hint:
              AppLocalizations.of(context)?.fifteenMinOfVideoGames ??
              '15 minutes of video games',
          label: AppLocalizations.of(context)?.reward ?? 'Reward',
        ),
        // 奖励提醒
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
          child: Row(
            children: [
              // 显示奖励
              ValueBuilder<bool?>(
                builder: (value, update) {
                  return Checkbox(
                    value: value,
                    onChanged: (bool? newValue) {
                      update(newValue!);
                    },
                  );
                },
                initialValue: controller.showReward,
                onUpdate: (value) {
                  controller.showReward = value!;
                },
              ),
              Text(AppLocalizations.of(context)?.showReward ?? 'Show Reward'),
              IconButton(
                onPressed: () {
                  controller.handleShowSmallTooltip(
                    context,
                    AppLocalizations.of(context)?.showReward ?? '',
                    AppLocalizations.of(context)?.remainderOfReward ?? '',
                  );
                },
                icon: const Icon(Icons.info, color: Colors.grey, size: 20),
              ),
            ],
          ),
        ),

        // 习惯契约
        ListTile(
          title: Text(
            AppLocalizations.of(context)?.habitContract ?? 'Contract',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            AppLocalizations.of(context)?.habitContractDescription ??
                'Contract Description',
            textAlign: TextAlign.left,
          ),
        ),
        const SizedBox(height: 10),

        // 惩罚
        TextContainer(
          controller: controller.sanctionCtr,
          hint:
              AppLocalizations.of(context)?.donateToCharity ??
              'Donate to charity',
          label: AppLocalizations.of(context)?.sanction ?? 'Sanction',
        ),
        // 显示惩罚
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
          child: Row(
            children: [
              // 显示惩罚
              ValueBuilder<bool?>(
                builder: (value, update) {
                  return Checkbox(
                    value: value,
                    onChanged: (bool? newValue) {
                      update(newValue!);
                    },
                  );
                },
                initialValue: controller.showSanction,
                onUpdate: (value) {
                  controller.showSanction = value!;
                },
              ),
              Text(
                AppLocalizations.of(context)?.showSanction ?? 'Show Sanction',
              ),
              IconButton(
                onPressed: () {
                  controller.handleShowSmallTooltip(
                    context,
                    AppLocalizations.of(context)?.showSanction ?? '',
                    AppLocalizations.of(context)?.remainderOfSanction ?? '',
                  );
                },
                icon: const Icon(Icons.info, color: Colors.grey, size: 20),
              ),
            ],
          ),
        ),

        // 责任伙伴
        TextContainer(
          controller: controller.accountantCtr,
          hint: AppLocalizations.of(context)?.dan ?? 'Accountant',
          label:
              AppLocalizations.of(context)?.accountabilityPartner ?? 'Partner',
        ),

        const SizedBox(height: 110),
      ],
    );
  }

  Container _buildTwoDayRule(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
      child: Row(
        children: [
          // 是否启用[两天规则]
          ValueBuilder<bool?>(
            builder: (value, update) {
              return Checkbox(
                value: value,
                onChanged: (bool? newValue) {
                  update(newValue!);
                },
              );
            },
            initialValue: controller.twoDayRule,
            onUpdate: (value) {
              controller.twoDayRule = value!;
            },
          ),
          Text(AppLocalizations.of(context)?.useTwoDayRule ?? ''),
          IconButton(
            onPressed: () {
              controller.handleShowSmallTooltip(
                context,
                AppLocalizations.of(context)?.twoDayRule ?? '',
                AppLocalizations.of(context)?.twoDayRuleDescription ?? '',
              );
            },
            icon: const Icon(Icons.info, color: Colors.grey, size: 20),
          ),
        ],
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    String appTitle;
    if (controller.isCreate) {
      appTitle = AppLocalizations.of(context)?.createHabit ?? 'Create Habit';
    } else {
      appTitle = AppLocalizations.of(context)?.editHabit ?? 'Edit Habit';
    }
    return AppBar(
      title: Text(appTitle),
      backgroundColor: Colors.transparent,
      iconTheme: Theme.of(context).iconTheme,
      actions: [
        if (!controller.isCreate)
          IconButton(
            icon: Icon(
              Icons.delete,
              semanticLabel: AppLocalizations.of(context)?.delete ?? 'delete',
            ),
            color: AppColors.red,
            tooltip: AppLocalizations.of(context)?.delete ?? 'delete',
            onPressed: controller.handleDeleteHabit,
          ),
      ],
    );
  }

  FloatingActionButton _buildFloatingActionButton(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        controller.handleFloatActionPressed(context);
      },
      child: Icon(
        Icons.check,
        semanticLabel: AppLocalizations.of(context)?.save,
        color: Colors.white,
        size: 35,
      ),
    );
  }
}
