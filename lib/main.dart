import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habo/core/dependency_injection.dart';
import 'package:habo/core/theme/app_theme.dart';
import 'package:habo/routes/app_pages.dart';

import 'core/generated/l10n/app_localizations.dart';
import 'global.dart';

Future<void> main() async {
  await Global.init();
  runApp(const MovieLabApp());
}

class MovieLabApp extends StatelessWidget {
  const MovieLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Habo',
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      initialBinding: DependencyInjectionBindings(),

      // 国际化支持
      locale: Get.deviceLocale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
