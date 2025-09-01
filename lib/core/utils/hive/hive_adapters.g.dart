// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_adapters.dart';

// **************************************************************************
// AdaptersGenerator
// **************************************************************************

class HiveSettingAdapter extends TypeAdapter<HiveSetting> {
  @override
  final typeId = 0;

  @override
  HiveSetting read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HiveSetting(
      theme: fields[0] == null ? Themes.device : fields[0] as Themes,
      weekStart: fields[1] == null
          ? StartingDayOfWeek.monday
          : fields[1] as StartingDayOfWeek,
      dailyNotTime: fields[2] == null
          ? const TimeOfDay(hour: 20, minute: 0)
          : fields[2] as TimeOfDay,
      showDailyNot: fields[3] == null ? true : fields[3] as bool,
      soundEffects: fields[4] == null ? true : fields[4] as bool,
      showMonthName: fields[5] == null ? true : fields[5] as bool,
      seenOnboarding: fields[6] == null ? false : fields[6] as bool,
      checkColor: fields[7] == null ? AppColors.primary : fields[7] as Color,
      failColor: fields[8] == null ? AppColors.red : fields[8] as Color,
      skipColor: fields[9] == null ? AppColors.skip : fields[9] as Color,
    );
  }

  @override
  void write(BinaryWriter writer, HiveSetting obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.theme)
      ..writeByte(1)
      ..write(obj.weekStart)
      ..writeByte(2)
      ..write(obj.dailyNotTime)
      ..writeByte(3)
      ..write(obj.showDailyNot)
      ..writeByte(4)
      ..write(obj.soundEffects)
      ..writeByte(5)
      ..write(obj.showMonthName)
      ..writeByte(6)
      ..write(obj.seenOnboarding)
      ..writeByte(7)
      ..write(obj.checkColor)
      ..writeByte(8)
      ..write(obj.failColor)
      ..writeByte(9)
      ..write(obj.skipColor);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HiveSettingAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class HiveHabitAdapter extends TypeAdapter<HiveHabit> {
  @override
  final typeId = 1;

  @override
  HiveHabit read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HiveHabit(
      id: (fields[1] as num).toInt(),
      position: (fields[2] as num).toInt(),
      title: fields[4] as String,
      twoDayRule: fields[5] as bool,
      cue: fields[6] as String,
      routine: fields[7] as String,
      reward: fields[8] as String,
      showReward: fields[9] as bool,
      advanced: fields[10] as bool,
      notification: fields[11] as bool,
      notTime: fields[12] as TimeOfDay,
      sanction: fields[13] as String,
      showSanction: fields[14] as bool,
      accountant: fields[15] as String,
    );
  }

  @override
  void write(BinaryWriter writer, HiveHabit obj) {
    writer
      ..writeByte(14)
      ..writeByte(1)
      ..write(obj.id)
      ..writeByte(2)
      ..write(obj.position)
      ..writeByte(4)
      ..write(obj.title)
      ..writeByte(5)
      ..write(obj.twoDayRule)
      ..writeByte(6)
      ..write(obj.cue)
      ..writeByte(7)
      ..write(obj.routine)
      ..writeByte(8)
      ..write(obj.reward)
      ..writeByte(9)
      ..write(obj.showReward)
      ..writeByte(10)
      ..write(obj.advanced)
      ..writeByte(11)
      ..write(obj.notification)
      ..writeByte(12)
      ..write(obj.notTime)
      ..writeByte(13)
      ..write(obj.sanction)
      ..writeByte(14)
      ..write(obj.showSanction)
      ..writeByte(15)
      ..write(obj.accountant);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HiveHabitAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class HiveEventAdapter extends TypeAdapter<HiveEvent> {
  @override
  final typeId = 2;

  @override
  HiveEvent read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HiveEvent(
      habitId: (fields[1] as num).toInt(),
      dateTime: fields[2] as DateTime,
      dayType: fields[3] as DayType,
      comment: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, HiveEvent obj) {
    writer
      ..writeByte(4)
      ..writeByte(1)
      ..write(obj.habitId)
      ..writeByte(2)
      ..write(obj.dateTime)
      ..writeByte(3)
      ..write(obj.dayType)
      ..writeByte(4)
      ..write(obj.comment);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HiveEventAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class DayTypeAdapter extends TypeAdapter<DayType> {
  @override
  final typeId = 3;

  @override
  DayType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return DayType.clear;
      case 1:
        return DayType.check;
      case 2:
        return DayType.fail;
      case 3:
        return DayType.skip;
      default:
        return DayType.clear;
    }
  }

  @override
  void write(BinaryWriter writer, DayType obj) {
    switch (obj) {
      case DayType.clear:
        writer.writeByte(0);
      case DayType.check:
        writer.writeByte(1);
      case DayType.fail:
        writer.writeByte(2);
      case DayType.skip:
        writer.writeByte(3);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DayTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
