import 'package:get/get.dart';
import '../controllers/sign_up_controller.dart';

class SignUpBinding extends Bindings {
  @override
  void dependencies() {
    // Create SignUpController with safe initialization
    Get.lazyPut<SignUpController>(
      () => SignUpController(),
      fenix: true, // Allow recreation if needed
    );
  }
}
