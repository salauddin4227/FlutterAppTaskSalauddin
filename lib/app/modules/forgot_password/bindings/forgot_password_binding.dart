import 'package:get/get.dart';
import '../controllers/forgot_password_controller.dart';

class ForgotPasswordBinding extends Bindings {
  @override
  void dependencies() {
    // Create ForgotPasswordController with safe initialization
    Get.lazyPut<ForgotPasswordController>(
      () => ForgotPasswordController(),
      fenix: true, // Allow recreation if needed
    );
  }
}
