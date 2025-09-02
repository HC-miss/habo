import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:habo/core/generated/l10n/app_localizations.dart';
import 'package:habo/core/generated/l10n/app_localizations_en.dart';
import 'package:habo/core/utils/statistics.dart';
import 'package:habo/data/service/setting_service.dart';

class OverallStatisticsCard extends StatelessWidget {
  final OverallStatisticsData total;
  final int habits;

  const OverallStatisticsCard({
    super.key,
    required this.total,
    required this.habits,
  });

  @override
  Widget build(BuildContext context) {
    SettingService settingService = SettingService.to;

    return Padding(
      padding: const EdgeInsets.only(top: 28.0, bottom: 16.0),
      child: Column(
        children: [
          // 饼图
          SizedBox(
            height: 200,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // 饼图
                PieChart(
                  PieChartData(
                    sections: showingSections(context, settingService),
                  ),
                  swapAnimationDuration: const Duration(
                    milliseconds: 150,
                  ), // Optional
                  swapAnimationCurve: Curves.linear, // Optional
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppLocalizations.of(context)?.habits ??
                          AppLocalizationsEn().habits,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      habits.toString(),
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.check,
                    color: settingService.settingData.value.checkColor,
                  ),
                  Text(
                    total.checks.toString(),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.last_page,
                    color: settingService.settingData.value.skipColor,
                  ),
                  Text(
                    total.skips.toString(),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.close,
                    color: settingService.settingData.value.failColor,
                  ),
                  Text(
                    total.fails.toString(),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  List<PieChartSectionData> showingSections(
    BuildContext context,
    SettingService settingService,
  ) {
    return [
      if (total.checks != 0)
        PieChartSectionData(
          color: settingService.settingData.value.checkColor,
          value: total.checks.toDouble(),
          badgeWidget: const Icon(Icons.check, color: Colors.white),
          title: '',
          radius: 25.0,
          titleStyle: const TextStyle(
            fontSize: 16.0,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      if (total.skips != 0)
        PieChartSectionData(
          color: settingService.settingData.value.skipColor,
          value: total.skips.toDouble(),
          badgeWidget: const Icon(Icons.last_page, color: Colors.white),
          title: '',
          radius: 25.0,
          titleStyle: const TextStyle(
            fontSize: 16.0,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      if (total.fails != 0)
        PieChartSectionData(
          color: settingService.settingData.value.failColor,
          value: total.fails.toDouble(),
          badgeWidget: const Icon(Icons.close, color: Colors.white),
          title: '',
          radius: 25.0,
          titleStyle: const TextStyle(
            fontSize: 16.0,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
    ];
  }
}
