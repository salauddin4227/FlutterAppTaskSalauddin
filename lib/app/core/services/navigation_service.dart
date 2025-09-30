import 'package:get/get.dart';

class NavigationService {
  static NavigationService get instance => Get.find<NavigationService>();

  /// Safe navigation to Sign In
  static Future<void> goToSignIn() async {
    try {
      // Navigate without aggressive cleanup - let GetX handle lifecycle
      await Get.offAllNamed('/sign-in');
    } catch (e) {
      // Fallback navigation
      Get.offAllNamed('/sign-in');
    }
  }

  /// Safe navigation to Sign Up
  static Future<void> goToSignUp() async {
    try {
      // Navigate without aggressive cleanup - let GetX handle lifecycle
      await Get.offAllNamed('/sign-up');
    } catch (e) {
      // Fallback navigation
      Get.offAllNamed('/sign-up');
    }
  }

  /// Safe navigation to Forgot Password
  static Future<void> goToForgotPassword() async {
    try {
      await Get.toNamed('/forgot-password');
    } catch (e) {
      Get.toNamed('/forgot-password');
    }
  }

  /// Initialize the navigation service
  static void init() {
    Get.put(NavigationService(), permanent: true);
  }
}
