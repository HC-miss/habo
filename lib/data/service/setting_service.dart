import 'package:get/get.dart';
import 'package:habo/core/utils/notifications.dart';
import 'package:habo/core/values/assets.dart';
import 'package:habo/core/values/hvie_box.dart';
import 'package:habo/data/model/hive/hive_setting.dart';
import 'package:hive_ce/hive.dart';
import 'package:just_audio/just_audio.dart';

class SettingService extends GetxService {
  static SettingService get to => Get.find<SettingService>();

  var settingData = HiveSetting().obs;
  var isInitialized = false.obs;

  final _checkPlayer = AudioPlayer(handleAudioSessionActivation: false);
  final _clickPlayer = AudioPlayer(handleAudioSessionActivation: false);

  @override
  void onInit() async {
    super.onInit();
    await loadData();
    // 加载数据
    isInitialized.value = true;
    // 初始化音频
    _checkPlayer.setAsset(AppAssets.soundsCheck);
    _clickPlayer.setAsset(AppAssets.soundsClick);
  }

  @override
  void onClose() {
    _checkPlayer.dispose();
    _clickPlayer.dispose();
    super.onClose();
  }

  Future<void> loadData() async {
    // 设计错误 导致这个Box就装了一个对象
    Box<HiveSetting> box = Hive.box(HiveBoxes.setting);

    if (box.isNotEmpty) {
      settingData.value = box.get(HiveBoxes.setting)!;
    }
  }

  Future<void> saveData() async {
    Box<HiveSetting> box = Hive.box(HiveBoxes.setting);
    await box.put(HiveBoxes.setting, settingData.value);
  }

  resetAppNotification() {
    // 是否显示每日提示
    if (settingData.value.showDailyNot) {
      // 每日提醒时间
      resetAppNotificationIfMissing(settingData.value.dailyNotTime);
    }

  }

  /// 播放检查声音
  playCheckSound() {
    if (settingData.value.soundEffects) {
      _checkPlayer.setClip(
        start: Duration(seconds: 0),
        end: Duration(seconds: 2),
      );
      _checkPlayer.play();
    }
  }

  /// 播放点击声音
  playClickSound() {
    if (settingData.value.soundEffects) {
      _clickPlayer.setClip(
        start: Duration(seconds: 0),
        end: Duration(seconds: 2),
      );
      _clickPlayer.play();
    }
  }
}
