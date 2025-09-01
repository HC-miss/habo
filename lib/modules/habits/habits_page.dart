import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habo/core/generated/l10n/app_localizations.dart';
import 'package:habo/routes/app_pages.dart';

import 'habits_controller.dart';
import 'widgets/calender_column.dart';

class HabitsPage extends GetView<HabitsController> {
  const HabitsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: controller.obx(
        (state) {
          return const CalenderColumn();
        },
        onEmpty: const Center(child: Text('No habits')),
        onError: (error) => Center(child: Text(error ?? '')),
        onLoading: const Center(child: CircularProgressIndicator()),
      ),
      floatingActionButton: _buildFloatingActionButton(context),
    );
  }

  FloatingActionButton _buildFloatingActionButton(BuildContext context) {
    return FloatingActionButton(
      onPressed: controller.handleFloatingActionButtonPressed,
      child: Icon(
        Icons.add,
        color: Colors.white,
        semanticLabel: AppLocalizations.of(context)?.add,
        size: 35,
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      title: const Text('Habo', style: TextStyle(fontWeight: FontWeight.bold)),
      backgroundColor: Colors.transparent,
      // 解决滚动引起的appbar的变色
      scrolledUnderElevation: 0,
      actions: [
        IconButton(
          icon: Icon(
            Icons.bar_chart,
            semanticLabel: AppLocalizations.of(context)?.statistics,
          ),
          color: Colors.grey.shade400,
          tooltip: AppLocalizations.of(context)?.statistics,
          onPressed: () {
            Get.toNamed(AppRoutes.statisticsPage);
          },
        ),

        IconButton(
          icon: Icon(
            Icons.settings,
            semanticLabel: AppLocalizations.of(context)?.settings,
          ),
          color: Colors.grey.shade400,
          tooltip: AppLocalizations.of(context)?.settings,
          onPressed: () {
            // TODO goSettings hideSnackBar
            // Get.toNamed(AppRoutes.settingsPage);
          },
        ),
      ],
    );
  }
}
