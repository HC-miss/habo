import 'package:flutter/material.dart';
import 'package:habo/core/values/colors.dart';
import 'package:habo/core/values/types.dart';
import 'package:habo/data/model/hive/hive_event.dart';
import 'package:habo/data/model/hive/hive_habit.dart';
import 'package:habo/data/model/hive/hive_setting.dart';
import 'package:hive_ce/hive.dart';
import 'package:table_calendar/table_calendar.dart';

part 'hive_adapters.g.dart';

@GenerateAdapters([
  AdapterSpec<DayType>(),
  AdapterSpec<HiveSetting>(),
  AdapterSpec<HiveHabit>(),
  AdapterSpec<HiveEvent>(),
])
class HiveAdapters {}
