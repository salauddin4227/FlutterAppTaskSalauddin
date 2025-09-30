import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    print('SplashController: onInit called');
  }

  @override
  void onReady() {
    super.onReady();
    print('SplashController: onReady called');
    _navigateToOnboarding();
  }

  void _navigateToOnboarding() {
    print('SplashController: Starting 3-second timer for navigation');
    Future.delayed(const Duration(seconds: 3), () {
      print('SplashController: Timer completed, navigating to onboarding');
      try {
        // Try using Routes constant first
        print('SplashController: Attempting navigation to ${Routes.ONBOARDING}');
        Get.offNamed(Routes.ONBOARDING);
      } catch (e) {
        print('SplashController: Navigation failed with Routes constant: $e');
        try {
          // Fallback to direct path
          print('SplashController: Attempting fallback navigation to /onboarding');
          Get.offNamed('/onboarding');
        } catch (e2) {
          print('SplashController: Fallback navigation also failed: $e2');
          // Ultimate fallback to sign-in
          print('SplashController: Using ultimate fallback to sign-in');
          Get.offNamed('/sign-in');
        }
      }
    });
  }

  @override
  void onClose() {
    print('SplashController: onClose called');
    super.onClose();
  }
}
