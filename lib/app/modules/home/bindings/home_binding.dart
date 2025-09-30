import 'package:get/get.dart';
import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    // Create the HomeController with safe initialization
    Get.lazyPut<HomeController>(
      () => HomeController(),
    );
  }
}
