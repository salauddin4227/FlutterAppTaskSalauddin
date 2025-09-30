import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:email_validator/email_validator.dart';
import '../../../core/constants/app_strings.dart';
import '../../../shared/widgets/success_dialog.dart';

class SignUpController extends GetxController {
  // Form key
  final formKey = GlobalKey<FormState>();
  
  // Text controllers
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // Observable password text for reactive UI
  final passwordText = ''.obs;
  
  // Loading state
  final isLoading = false.obs;

  // Password strength properties
  final passwordStrength = ''.obs;
  final passwordStrengthLevel = 0.obs; // 0-4 levels
  final passwordStrengthText = ''.obs; // Strong/Medium/Weak/Invalid
  final passwordValidationPassed = false.obs;
  final passwordSuggestion = ''.obs;

  @override
  void onClose() {
    // Don't dispose controllers manually - let GetX handle lifecycle
    // This prevents "TextEditingController was used after being disposed" errors
    super.onClose();
  }

  // Validation methods
  String? validateFullName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Full name is required';
    }
    if (value.length < 2) {
      return 'Full name must be at least 2 characters';
    }
    return null;
  }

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



  // Sign up method
  Future<void> signUp() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    try {
      isLoading.value = true;
      
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Show success dialog
      _showSuccessDialog();
      
    } catch (e) {
      Get.snackbar(
        'Error',
        'Sign up failed: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Navigation methods
  void goToSignIn() {
    try {
      // Navigate without self-deletion - let GetX handle lifecycle
      Get.offNamed('/sign-in');
    } catch (e) {
      // Fallback navigation
      Get.offAllNamed('/sign-in');
    }
  }

  void goToLocation() {
    try {
      // Navigate without deleting self - let binding handle cleanup
      Get.offNamed('/location');
    } catch (e) {
      print('Navigation error: $e');
      // Fallback navigation
      Get.offAllNamed('/location');
    }
  }

  // Enhanced password strength checker
  void checkPasswordStrength(String password) {
    // Update observable password text
    passwordText.value = password;

    if (password.isEmpty) {
      _resetPasswordStrength();
      return;
    }

    // Check various password criteria
    bool hasMinLength = password.length >= 8;
    bool hasLetters = password.contains(RegExp(r'[a-zA-Z]'));
    bool hasNumbers = password.contains(RegExp(r'[0-9]'));
    bool hasSpecialChars = password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

    // Calculate strength level (0-4)
    int strengthLevel = 0;

    if (password.length >= 6) strengthLevel++;
    if (hasMinLength) strengthLevel++; // 8+ characters
    if (hasLetters && hasNumbers) strengthLevel++;
    if (hasSpecialChars) strengthLevel++;

    // Update strength level
    passwordStrengthLevel.value = strengthLevel;

    // Update strength text
    switch (strengthLevel) {
      case 0:
      case 1:
        passwordStrengthText.value = 'Weak';
        passwordValidationPassed.value = false;
        break;
      case 2:
        passwordStrengthText.value = 'Medium';
        passwordValidationPassed.value = false;
        break;
      case 3:
        passwordStrengthText.value = 'Strong';
        passwordValidationPassed.value = true;
        break;
      case 4:
        passwordStrengthText.value = 'Very Strong';
        passwordValidationPassed.value = true;
        break;
      default:
        passwordStrengthText.value = 'Invalid';
        passwordValidationPassed.value = false;
    }

    // Update suggestion text
    if (strengthLevel >= 3) {
      passwordSuggestion.value = 'Great! Your password is strong and secure.';
    } else if (!hasMinLength) {
      passwordSuggestion.value = 'At least 8 characters with a combination of letters and numbers.';
    } else if (!hasLetters || !hasNumbers) {
      passwordSuggestion.value = 'Include both letters and numbers for better security.';
    } else {
      passwordSuggestion.value = 'Consider adding special characters for maximum security.';
    }

    // Update legacy password strength for backward compatibility
    passwordStrength.value = passwordStrengthText.value;
  }

  void _resetPasswordStrength() {
    passwordStrengthLevel.value = 0;
    passwordStrengthText.value = '';
    passwordValidationPassed.value = false;
    passwordSuggestion.value = '';
    passwordStrength.value = '';
  }

  // Show success dialog with custom design
  void _showSuccessDialog() {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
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

              // Success icon with decorative elements
             Container(width: 180, height: 180, child: Image.asset("assets/icon/regiSuccess.png")),

              const SizedBox(height: 24),

              // Title
              const Text(
                'Successfully Registered',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 12),

              // Message
              const Text(
                'Your account has been registered successfully, now let\'s enjoy our features!',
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
                    // Close dialog first
                    Get.back();

                    // Wait for dialog to close completely
                    await Future.delayed(const Duration(milliseconds: 300));

                    // Then navigate safely
                    goToLocation();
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
}
