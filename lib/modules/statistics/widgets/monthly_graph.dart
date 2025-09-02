import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habo/core/utils/statistics.dart';
import 'package:habo/core/values/types.dart';
import 'package:habo/data/service/setting_service.dart';
import 'package:intl/intl.dart';

class MonthlyGraph extends StatefulWidget {
  final StatisticsData data;

  const MonthlyGraph({super.key, required this.data});

  @override
  State<MonthlyGraph> createState() => _MonthlyGraphState();
}

class _MonthlyGraphState extends State<MonthlyGraph> {
  bool showCheck = true;
  bool showSkip = true;
  bool showFail = true;
  late int year;

  SettingService settingService = SettingService.to;

  @override
  initState() {
    super.initState();
    year = widget.data.monthlyCheck.lastKey()!;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // 按钮组
            Row(
              children: [
                Material(
                  color: showCheck
                      ? settingService.settingData.value.checkColor
                      : Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(10),
                  elevation: 2,
                  child: SizedBox.square(
                    dimension: 32,
                    child: IconButton(
                      splashColor: Colors.transparent,
                      onPressed: () {
                        setState(() {
                          showCheck = !showCheck;
                        });
                      },
                      icon: const Icon(Icons.check, size: 16),
                      color: showCheck
                          ? Colors.white
                          : settingService.settingData.value.checkColor,
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                Material(
                  color: showSkip
                      ? settingService.settingData.value.skipColor
                      : Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(10),
                  elevation: 2,
                  child: SizedBox.square(
                    dimension: 32,
                    child: IconButton(
                      splashColor: Colors.transparent,
                      onPressed: () {
                        setState(() {
                          showSkip = !showSkip;
                        });
                      },
                      icon: const Icon(Icons.last_page, size: 16),
                      color: showSkip
                          ? Colors.white
                          : settingService.settingData.value.skipColor,
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                Material(
                  color: showFail
                      ? settingService.settingData.value.failColor
                      : Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(10),
                  elevation: 2,
                  child: SizedBox.square(
                    dimension: 32,
                    child: IconButton(
                      splashColor: Colors.transparent,
                      onPressed: () {
                        setState(() {
                          showFail = !showFail;
                        });
                      },
                      icon: const Icon(Icons.close, size: 16),
                      color: showFail
                          ? Colors.white
                          : settingService.settingData.value.failColor,
                    ),
                  ),
                ),
              ],
            ),

            // 下拉选年份
            DropdownButtonHideUnderline(
              child: DropdownButton<int>(
                items: widget.data.monthlyCheck.keys.map((int value) {
                  return DropdownMenuItem(
                    value: value,
                    child: Text(value.toString(), textAlign: TextAlign.center),
                  );
                }).toList(),
                value: year,
                onChanged: (value) {
                  setState(() {
                    year = value!;
                  });
                },
              ),
            ),
          ],
        ),

        SizedBox(
          height: 150,
          child: BarChart(
            BarChartData(
              maxY: 31,
              barTouchData: barTouchData,
              // 仅有下标
              titlesData: titlesData,
              // 无边框
              borderData: borderData,
              // 无网格
              gridData: const FlGridData(show: false),
              barGroups: barGroups(),
              alignment: BarChartAlignment.spaceAround,
              // 限制Y轴最大值 一个月最大31天
            ),
            // 切换新的值时的动画相关参数
            swapAnimationDuration: const Duration(
              milliseconds: 150,
            ), // Optional
            swapAnimationCurve: Curves.linear, // Optional
          ),
        ),
      ],
    );
  }

  FlBorderData get borderData {
    return FlBorderData(show: false);
  }

  FlTitlesData get titlesData {
    return FlTitlesData(
      show: true,
      bottomTitles: AxisTitles(
        sideTitles: SideTitles(showTitles: true, getTitlesWidget: getTitles),
      ),
      leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
    );
  }

  Widget getTitles(double value, TitleMeta meta) {
    String text;
    text = DateFormat(
      'M',
      Get.locale?.languageCode,
    ).dateSymbols.NARROWMONTHS[value.toInt()].toUpperCase();

    const style = TextStyle(
      color: Color(0xff7589a2),
      fontWeight: FontWeight.bold,
      fontSize: 12,
    );
    return SideTitleWidget(
      axisSide: meta.axisSide,
      child: Text(text, style: style),
    );
  }

  BarTouchData get barTouchData {
    return BarTouchData(
      // 禁用触摸
      enabled: false,
      touchTooltipData: BarTouchTooltipData(
        tooltipBgColor: Colors.transparent,
        getTooltipItem: (group, groupIndex, rod, rodIndex) {
          return BarTooltipItem('', const TextStyle(color: Colors.transparent));
        },
      ),
    );
  }

  // Color getTooltipColor(BarChartGroupData group) {
  //   return Colors.transparent;
  // }

  List<BarChartGroupData> barGroups() {
    List<BarChartGroupData> result = [];

    double width = 10;
    if (showCheck) width -= 2;
    if (showSkip) width -= 2;
    if (showFail) width -= 2;

    if (widget.data.monthlyCheck.isNotEmpty) {
      for (
        int i = 0;
        i < widget.data.monthlyCheck[year]![DayType.check]!.length;
        ++i
      ) {
        result.add(
          BarChartGroupData(
            x: i,
            barRods: [
              if (showCheck)
                BarChartRodData(
                  color: settingService.settingData.value.checkColor,
                  width: width,
                  toY: widget.data.monthlyCheck[year]![DayType.check]![i]
                      .toDouble(),
                ),

              if (showSkip)
                BarChartRodData(
                  color: settingService.settingData.value.skipColor,
                  width: width,
                  toY: widget.data.monthlyCheck[year]![DayType.skip]![i]
                      .toDouble(),
                ),

              if (showFail)
                BarChartRodData(
                  color: settingService.settingData.value.failColor,
                  width: width,
                  toY: widget.data.monthlyCheck[year]![DayType.fail]![i]
                      .toDouble(),
                ),

              if (!showCheck && !showSkip && !showFail)
                BarChartRodData(toY: 0, color: Colors.transparent, width: 4),
            ],
          ),
        );
      }
    } else {
      result.add(
        BarChartGroupData(
          x: 0,
          barRods: [BarChartRodData(width: width, toY: 0)],
        ),
      );
    }

    return result;
  }
}
