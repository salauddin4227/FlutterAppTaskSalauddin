import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:email_validator/email_validator.dart';

class SignInController extends GetxController {
  // Form key
  final formKey = GlobalKey<FormState>();
  
  // Text controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  
  // Loading state
  final isLoading = false.obs;

  // Remember me state
  final rememberMe = false.obs;

  @override
  void onInit() {
    super.onInit();
    print('SignInController: Initialized');
  }

  @override
  void onClose() {
    // Don't dispose controllers manually - let GetX handle lifecycle
    // This prevents "TextEditingController was used after being disposed" errors
    super.onClose();
  }

  // Validation methods
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!EmailValidator.validate(value)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }
    return null;
  }

  // Sign in method
  Future<void> signIn() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    try {
      isLoading.value = true;
      
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Show success message
      Get.snackbar(
        'Success',
        'Sign in successful!',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );

      // Navigate to home page
      goToHome();
      
    } catch (e) {
      Get.snackbar(
        'Error',
        'Sign in failed: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Navigation methods
  void goToSignUp() {
    try {
      // Navigate without self-deletion - let GetX handle lifecycle
      Get.offNamed('/sign-up');
    } catch (e) {
      Get.offNamed('/sign-up');
    }
  }

  void goToForgotPassword() {
    try {
      Get.toNamed('/forgot-password');
    } catch (e) {
      print('Navigation error: $e');
      Get.toNamed('/forgot-password');
    }
  }

  void goToHome() {
    try {
      // Navigate to home page and clear all previous routes
      Get.offAllNamed('/home');
    } catch (e) {
      print('Navigation error: $e');
      // Fallback navigation
      Get.offAllNamed('/home');
    }
  }

  // Toggle remember me
  void toggleRememberMe() {
    rememberMe.value = !rememberMe.value;
  }
}
