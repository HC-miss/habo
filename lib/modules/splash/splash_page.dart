import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:habo/core/values/assets.dart';

import 'splash_controller.dart';

class SplashPage extends GetView<SplashController> {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(AppAssets.imagesIcon, width: 72),
            Text("Habo", style: Theme.of(context).textTheme.headlineSmall),
          ],
        ),
      ),
    );
  }
}
