import 'package:get/get.dart';
import 'package:habo/data/service/setting_service.dart';


class DependencyInjectionBindings with Bindings  {
  @override
  void dependencies() {
    // 全局dio实例
    // Get.put<DioService>(DioService());
    // 全局设置
    Get.put<SettingService>(SettingService());
    // // 全局DioClient
    // Get.put<DioClient>(DioClient());
    // // 用户信息
    // Get.put<UserService>(UserService());
    Get.lazyPut(() => SettingService());
  }
}
