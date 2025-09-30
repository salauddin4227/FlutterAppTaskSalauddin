import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Language {
  final String name;
  final String code;
  final String flag;

  Language({
    required this.name,
    required this.code,
    required this.flag,
  });
}

class LanguageController extends GetxController {
  // Loading state
  final isLoading = false.obs;
  
  // Selected language
  final selectedLanguage = Rxn<Language>();

  // Available languages
  final List<Language> languages = [
    Language(name: 'English (US)', code: 'en_US', flag: '🇺🇸'),
    Language(name: 'Indonesia', code: 'id_ID', flag: '🇮🇩'),
    Language(name: 'Afghanistan', code: 'af_AF', flag: '🇦🇫'),
    Language(name: 'Algeria', code: 'ar_DZ', flag: '🇩🇿'),
    Language(name: 'Malaysia', code: 'ms_MY', flag: '🇲🇾'),
    Language(name: 'Arabic', code: 'ar_SA', flag: '🇸🇦'),
  ];

  @override
  void onInit() {
    super.onInit();
    // Set English as default selected
    selectedLanguage.value = languages.first;
  }

  // Select language method
  void selectLanguage(Language language) {
    selectedLanguage.value = language;
  }

  // Continue method
  Future<void> continueToHome() async {
    if (selectedLanguage.value == null) {
      Get.snackbar(
        'Error',
        'Please select a language',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading.value = true;
      
      // Simulate saving language preference
      await Future.delayed(const Duration(seconds: 1));
      
      // Navigate to home
      goToHome();
      
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to save language: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Navigation methods
  void goToHome() {
    // Navigate to home page
    Get.offAllNamed('/home');

    // Show success message
    Get.snackbar(
      'Success',
      'Language preference saved! Welcome to Eduline!',
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }

  void goToLocation() {
    // Navigate back to location page
    Get.offNamed('/location');
  }
}
