import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/success_dialog.dart';
import '../../../routes/app_pages.dart';

class AuthController extends GetxController {
  // Form keys - create unique instances each time
  late final GlobalKey<FormState> signInFormKey;
  late final GlobalKey<FormState> signUpFormKey;
  
  // Text controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final fullNameController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  
  // Observable variables
  final RxBool isLoading = false.obs;
  final RxBool rememberMe = false.obs;
  final RxBool isPasswordVisible = false.obs;
  final RxBool isConfirmPasswordVisible = false.obs;
  final RxString passwordStrength = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // Initialize form keys with unique instances
    signInFormKey = GlobalKey<FormState>();
    signUpFormKey = GlobalKey<FormState>();
  }

  @override
  void onClose() {
    // Don't dispose controllers manually - let GetX handle lifecycle
    // This prevents "TextEditingController was used after being disposed" errors
    super.onClose();
  }

  // Sign In
  Future<void> signIn() async {
    if (signInFormKey.currentState?.validate() != true) return;
    
    try {
      isLoading.value = true;
      
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Show success message
      Get.snackbar(
        'Success',
        'Signed in successfully!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );

      // Navigate to home page
      goToHome();
      
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to sign in. Please try again.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Sign Up
  Future<void> signUp() async {
    if (signUpFormKey.currentState?.validate() != true) return;
    
    try {
      isLoading.value = true;
      
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));
      
      // Show success dialog
      SuccessDialog.show(
        title: AppStrings.successfullyRegistered,
        message: AppStrings.accountRegisteredSuccessfully,
        buttonText: AppStrings.continue_,
        onButtonPressed: () {
          Get.back(); // Close dialog
          goToSignIn();
        },
      );
      
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to create account. Please try again.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Navigation methods
  void goToSignUp() {
    Get.offNamed('/sign-up');
  }

  void goToSignIn() {
    Get.offNamed('/sign-in');
  }

  void goToForgotPassword() {
    Get.toNamed('/reset-password');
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

  // Password visibility toggles
  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  // Password strength checker
  void checkPasswordStrength(String password) {
    if (password.isEmpty) {
      passwordStrength.value = '';
      return;
    }
    
    if (Validators.isPasswordStrong(password)) {
      passwordStrength.value = AppStrings.passwordStrong;
    } else {
      passwordStrength.value = '';
    }
  }

  // Validation methods
  String? validateEmail(String? value) {
    return Validators.validateEmail(value);
  }

  String? validatePassword(String? value) {
    return Validators.validatePassword(value);
  }

  String? validateFullName(String? value) {
    return Validators.validateFullName(value);
  }

  String? validateConfirmPassword(String? value) {
    return Validators.validateConfirmPassword(value, passwordController.text);
  }

  // Helper methods
  void _clearForm() {
    emailController.clear();
    passwordController.clear();
    fullNameController.clear();
    confirmPasswordController.clear();
    rememberMe.value = false;
    passwordStrength.value = '';

    // Reset form validation state
    signInFormKey.currentState?.reset();
    signUpFormKey.currentState?.reset();
  }
}
