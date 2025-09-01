import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:habo/core/utils/notifications.dart';

import 'core/utils/hive/hive.dart';

// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:timeago/timeago.dart' as timeago;
// import 'core/utils/loading.dart';

/// 全局静态数据
class Global {
  /// 初始化
  static Future<void> init() async {
    // 显示布局信息
    debugPaintSizeEnabled = false;

    // 确保初始化
    WidgetsFlutterBinding.ensureInitialized();

    // 运行初始
    // await ScreenUtil.ensureScreenSize();

    // 设备方向
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    // 设置系统状态栏UI
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: Brightness.light,
      ),
    );

    // 字体许可
    LicenseRegistry.addLicense(() async* {
      final license = await rootBundle.loadString(
        'assets/google_fonts/OFL.txt',
      );
      yield LicenseEntryWithLineBreaks(['google_fonts'], license);
    });

    // 初始化Loading配置
    // Loading();

    // 初始化通知
    if (platformSupportsNotifications()) {
      initializeNotifications();
    }

    // 初始化Hive
    await HiveManager.init();


    // 初始化timeago配置
    // timeago.setLocaleMessages('zh', timeago.ZhCnMessages());
  }
}
