import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habo/core/generated/l10n/app_localizations.dart';
import 'package:habo/core/generated/l10n/app_localizations_en.dart';
import 'package:habo/core/utils/statistics.dart';
import 'package:habo/data/service/setting_service.dart';

import 'monthly_graph.dart';

class StatisticsCard extends StatelessWidget {
  final StatisticsData data;

  const StatisticsCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    SettingService settingService = Get.find<SettingService>();

    return Material(
      borderRadius: BorderRadius.circular(15.0),
      color: Theme.of(context).colorScheme.primaryContainer,
      shadowColor: Theme.of(context).shadowColor,
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 习惯标题
            Row(
              children: [
                Text(
                  data.title,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
            const SizedBox(height: 16),
            // 连续天数数据
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // 最多持续
                Column(
                  children: [
                    Text(
                      AppLocalizations.of(context)?.topStreak ??
                          AppLocalizationsEn().topStreak,
                      style: const TextStyle(fontSize: 18),
                    ),
                    Text(
                      data.topStreak.toString(),
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                // 当前持续
                Column(
                  children: [
                    Text(
                      AppLocalizations.of(context)?.currentStreak ??
                          AppLocalizationsEn().currentStreak,
                      style: const TextStyle(fontSize: 18),
                    ),
                    Text(
                      data.actualStreak.toString(),
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              AppLocalizations.of(context)?.total ?? AppLocalizationsEn().total,
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 16),
            // 总计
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
                      data.checks.toString(),
                      style: const TextStyle(
                        fontSize: 22,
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
                      data.checks.toString(),
                      style: const TextStyle(
                        fontSize: 22,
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
                      data.checks.toString(),
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 16),
            MonthlyGraph(data: data),
          ],
        ),
      ),
    );
  }
}
