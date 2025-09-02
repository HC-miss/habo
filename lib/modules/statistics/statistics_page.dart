import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habo/core/generated/l10n/app_localizations.dart';
import 'package:habo/core/generated/l10n/app_localizations_en.dart';
import 'package:habo/core/values/colors.dart';
import 'package:habo/modules/statistics/widgets/overall_statistics_card.dart';

import 'statistics_controller.dart';
import 'widgets/empty_statistics_image.dart';
import 'widgets/statistics_card.dart';

class StatisticsPage extends GetView<StatisticsController> {
  const StatisticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context)?.statistics ??
              AppLocalizationsEn().statistics,
        ),
        backgroundColor: Colors.transparent,
        iconTheme: Theme.of(context).iconTheme,
      ),
      body: controller.obx(
        (state) {
          return ListView(
            scrollDirection: Axis.vertical,
            physics: const BouncingScrollPhysics(),
            children: [
              OverallStatisticsCard(
                total: state!.allStatistics.total,
                habits: state.allStatistics.habitsData.length,
              ),

              ListView(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                children: state.allStatistics.habitsData.map((data) {
                  return Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: StatisticsCard(data: data),
                  );
                }).toList(),
              ),
            ],
          );
        },
        onEmpty: const EmptyStatisticsImage(),
        onLoading: const Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      ),
    );
  }
}
