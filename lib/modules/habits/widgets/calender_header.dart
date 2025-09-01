import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habo/data/service/setting_service.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class CalenderHeader extends StatelessWidget {
  const CalenderHeader({super.key});

  @override
  Widget build(BuildContext context) {
    var settingService = Get.find<SettingService>();
    return SizedBox(
      height: 30,
      child: ListView.builder(
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemCount: StartingDayOfWeek.values.length,
        itemBuilder: (context, index) {
          int start = settingService.settingData.value.weekStart.index;
          int day = (index + start) % StartingDayOfWeek.values.length;

          TextStyle tex = const TextStyle(fontSize: 18, color: Colors.grey);
          if (day == 5 || day == 6) {
            tex = TextStyle(fontSize: 18, color: Colors.red.shade300);
          }

          var weekday = DateFormat(
            'E',
            Get.locale?.languageCode,
          ).dateSymbols.WEEKDAYS[(day + 1) % 7];

          if (Get.locale?.languageCode == 'zh') {
            weekday = weekday.substring(2);
          } else {
            weekday = weekday.substring(0, 2).capitalize!;
          }

          return SizedBox(
            width: (context.mediaQuery.size.width - 36) / 7,
            child: Text(
              weekday,
              style: tex,
              textAlign: TextAlign.center,
            ),
          );
        },
      ),
    );
  }
}
