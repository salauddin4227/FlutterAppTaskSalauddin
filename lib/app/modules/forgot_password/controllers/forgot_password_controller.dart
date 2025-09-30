import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/validators.dart';
import '../../../routes/app_pages.dart';

class ForgotPasswordController extends GetxController {
  // Form keys
  final forgotPasswordFormKey = GlobalKey<FormState>();
  final resetPasswordFormKey = GlobalKey<FormState>();
  final verifyCodeFormKey = GlobalKey<FormState>();
  
  // Text controllers
  final emailController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final codeController = TextEditingController();
  
  // Observable variables
  final RxBool isLoading = false.obs;
  final RxString verificationCode = ''.obs;
  final RxInt resendTimer = 0.obs;
  final RxString userEmail = ''.obs;
  
  Timer? _timer;

  @override
  void onClose() {
    // Don't dispose controllers manually - let GetX handle lifecycle
    // This prevents "TextEditingController was used after being disposed" errors
    _timer?.cancel();
    super.onClose();
  }

  // Send verification code
  Future<void> sendVerificationCode() async {
    if (forgotPasswordFormKey.currentState?.validate() != true) return;

    try {
      isLoading.value = true;
      userEmail.value = emailController.text;

      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Navigate to reset password screen first
      Get.toNamed('/reset-password');

    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to send verification code. Please try again.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Verify code
  Future<void> verifyCode() async {
    try {
      // Check if we have a 4-digit code
      final code = verificationCode.value;
      if (code.isEmpty || code.length != 4) {
        Get.snackbar(
          'Error',
          'Please enter a 4-digit verification code',
          snackPosition: SnackPosition.TOP,
          backgroundColor: const Color(0xFFFF0000), // Red color
          colorText: const Color(0xFFFFFFFF), // White color
        );
        return;
      }
    } catch (e) {
      print('Error in verifyCode: $e');
      return;
    }

    try {
      isLoading.value = true;

      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      // Show success popup instead of navigating to success screen
      _showSuccessPopup();

    } catch (e) {
      Get.snackbar(
        'Error',
        'Invalid verification code. Please try again.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Reset password
  Future<void> resetPassword() async {
    if (resetPasswordFormKey.currentState?.validate() != true) return;

    try {
      isLoading.value = true;

      // Store the email for verification
      userEmail.value = emailController.text;

      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Navigate to verify code screen after setting password
      Get.toNamed('/verify-code');
      startResendTimer();

    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to reset password. Please try again.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Resend verification code
  Future<void> resendVerificationCode() async {
    if (resendTimer.value > 0) return;
    
    try {
      isLoading.value = true;
      
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      
      startResendTimer();
      
      Get.snackbar(
        'Success',
        'Verification code sent successfully!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to resend verification code. Please try again.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Start resend timer
  void startResendTimer() {
    resendTimer.value = 60; // 60 seconds
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (resendTimer.value > 0) {
        resendTimer.value--;
      } else {
        timer.cancel();
      }
    });
  }

  // Navigation methods
  void goToSignIn() {
    _safeNavigateToSignIn();
  }

  // Show success popup
  void _showSuccessPopup() {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Close button
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Get.back(),
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 16),

              // Success icon
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  size: 40,
                  color: Colors.blue,
                ),
              ),

              const SizedBox(height: 24),

              // Title
              const Text(
                'Success',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 16),

              // Message
              const Text(
                'Your password has been successfully created',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 32),

              // Continue button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () async {
                    try {
                      // Close dialog first
                      Get.back();

                      // Wait a moment for dialog to close
                      await Future.delayed(const Duration(milliseconds: 300));

                      // Safe navigation to sign in
                      await _safeNavigateToSignIn();
                    } catch (e) {
                      print('Error in success popup navigation: $e');
                      // Fallback: just close and try simple navigation
                      Get.offAllNamed('/sign-in');
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Continue',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  void goBack() {
    Get.back();
  }

  /// Safe navigation to sign in that prevents crashes
  Future<void> _safeNavigateToSignIn() async {
    try {
      // Navigate without self-deletion - let GetX handle lifecycle
      Get.offAllNamed('/sign-in');
    } catch (e) {
      // Ultimate fallback
      try {
        Get.offAllNamed('/sign-in');
      } catch (e2) {
        // Silent fallback
      }
    }
  }

  // Validation methods
  String? validateEmail(String? value) {
    return Validators.validateEmail(value);
  }

  String? validatePassword(String? value) {
    return Validators.validatePassword(value);
  }

  String? validateConfirmPassword(String? value) {
    return Validators.validateConfirmPassword(value, newPasswordController.text);
  }

  String? validateVerificationCode(String? value) {
    return Validators.validateVerificationCode(value);
  }

  // Code input methods
  void onCodeChanged(String value) {
    verificationCode.value = value;
    if (value.length == 4) {
      // Auto-submit when 4 digits are entered
      verifyCode();
    }
  }

  void onCodeDigitTap(String digit) {
    // Only allow digits 0-9 for PIN input
    if (digit == '.' || !RegExp(r'^[0-9]$').hasMatch(digit)) return;

    if (verificationCode.value.length < 4) {
      verificationCode.value += digit;
      codeController.text = verificationCode.value;

      if (verificationCode.value.length == 4) {
        verifyCode();
      }
    }
  }

  void onCodeBackspace() {
    if (verificationCode.value.isNotEmpty) {
      verificationCode.value = verificationCode.value.substring(0, verificationCode.value.length - 1);
      codeController.text = verificationCode.value;
    }
  }

  void clearCode() {
    verificationCode.value = '';
    codeController.clear();
  }
}
