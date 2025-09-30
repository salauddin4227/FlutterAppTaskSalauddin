import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LocationController extends GetxController {
  // Loading state
  final isLoading = false.obs;



  // Enable location method
  Future<void> enableLocation() async {
    try {
      isLoading.value = true;
      
      // Simulate location permission request
      await Future.delayed(const Duration(seconds: 1));
      
      // Navigate to language selection
      goToLanguageSelection();
      
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to enable location: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Skip location method
  void skipLocation() {
    // Navigate to language selection
    goToLanguageSelection();
  }

  // Navigation methods
  void goToLanguageSelection() {
    Get.offNamed('/language-selection');
  }
}
