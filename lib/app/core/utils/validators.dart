import 'package:email_validator/email_validator.dart';
import '../constants/app_strings.dart';

class Validators {
  // Email validation
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.emailRequired;
    }
    if (!EmailValidator.validate(value)) {
      return AppStrings.emailInvalid;
    }
    return null;
  }
  
  // Password validation
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.passwordRequired;
    }
    if (value.length < 8) {
      return AppStrings.passwordTooShort;
    }
    return null;
  }
  
  // Confirm password validation
  static String? validateConfirmPassword(String? value, String? password) {
    if (value == null || value.isEmpty) {
      return AppStrings.passwordRequired;
    }
    if (value != password) {
      return AppStrings.passwordMismatch;
    }
    return null;
  }
  
  // Full name validation
  static String? validateFullName(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.fullNameRequired;
    }
    if (value.trim().length < 2) {
      return 'Full name must be at least 2 characters';
    }
    return null;
  }
  
  // Verification code validation
  static String? validateVerificationCode(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.codeRequired;
    }
    if (value.length != 4) {
      return 'Please enter a valid 4-digit code';
    }
    return null;
  }
  
  // Check if password is strong
  static bool isPasswordStrong(String password) {
    if (password.length < 8) return false;
    
    bool hasLetter = password.contains(RegExp(r'[a-zA-Z]'));
    bool hasNumber = password.contains(RegExp(r'[0-9]'));
    
    return hasLetter && hasNumber;
  }
  
  // Get password strength message
  static String? getPasswordStrengthMessage(String? value) {
    if (value == null || value.isEmpty) return null;
    
    if (isPasswordStrong(value)) {
      return AppStrings.passwordStrong;
    }
    
    return null;
  }
}
