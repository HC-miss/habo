import 'package:get/get.dart';
import 'package:habo/routes/app_pages.dart';

class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    // 等待一段时间切换到主页
    Future.delayed(Duration(seconds: 2), () {
      Get.offAndToNamed(AppRoutes.mainPage);
    });
  }
}
