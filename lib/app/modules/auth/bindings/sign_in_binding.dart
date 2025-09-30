import 'package:get/get.dart';
import '../controllers/sign_in_controller.dart';

class SignInBinding extends Bindings {
  @override
  void dependencies() {
    // Create SignInController with safe initialization
    Get.lazyPut<SignInController>(
      () => SignInController(),
      fenix: true, // Allow recreation if needed
    );
  }
}
