import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/models/device_model.dart';
import '../../../core/services/api_service.dart';

class HomeController extends GetxController {
  // Observable variables
  final RxList<DeviceModel> devices = <DeviceModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isRefreshing = false.obs;
  final RxString errorMessage = ''.obs;
  final RxBool showCreateForm = false.obs;

  // Form controllers for creating/editing devices
  final TextEditingController nameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController colorController = TextEditingController();
  final TextEditingController capacityController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  // Form key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();
    loadDevices();
  }

  @override
  void onClose() {
    nameController.dispose();
    priceController.dispose();
    colorController.dispose();
    capacityController.dispose();
    descriptionController.dispose();
    super.onClose();
  }

  // Load all devices from API
  Future<void> loadDevices() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final deviceList = await ApiService.getAllDevices();
      devices.assignAll(deviceList);

    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar(
        'Error',
        'Failed to load devices: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Refresh devices
  Future<void> refreshDevices() async {
    try {
      isRefreshing.value = true;
      await loadDevices();
    } finally {
      isRefreshing.value = false;
    }
  }

  // Get devices by specific IDs
  Future<void> getDevicesByIds(List<String> ids) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final deviceList = await ApiService.getDevicesByIds(ids);
      devices.assignAll(deviceList);

      Get.snackbar(
        'Success',
        'Loaded ${deviceList.length} devices',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar(
        'Error',
        'Failed to load devices: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Create new device
  Future<void> createDevice() async {
    if (!formKey.currentState!.validate()) return;

    try {
      isLoading.value = true;

      // Create device data map
      Map<String, dynamic> deviceData = {};

      if (priceController.text.isNotEmpty) {
        deviceData['price'] = double.tryParse(priceController.text) ?? 0.0;
      }
      if (colorController.text.isNotEmpty) {
        deviceData['color'] = colorController.text;
      }
      if (capacityController.text.isNotEmpty) {
        deviceData['capacity'] = capacityController.text;
      }
      if (descriptionController.text.isNotEmpty) {
        deviceData['description'] = descriptionController.text;
      }

      final newDevice = DeviceModel(
        id: '', // Will be assigned by API
        name: nameController.text,
        data: deviceData.isNotEmpty ? deviceData : null,
      );

      final createdDevice = await ApiService.createDevice(newDevice);
      devices.insert(0, createdDevice); // Add to top of list

      // Clear form and hide it
      clearForm();
      showCreateForm.value = false;

      Get.snackbar(
        'Success',
        'Device "${createdDevice.name}" created successfully!',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to create device: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Update device
  Future<void> updateDevice(DeviceModel device) async {
    try {
      isLoading.value = true;

      final updatedDevice = await ApiService.updateDevice(device.id, device);

      // Update device in list
      final index = devices.indexWhere((d) => d.id == device.id);
      if (index != -1) {
        devices[index] = updatedDevice;
      }

      Get.snackbar(
        'Success',
        'Device "${updatedDevice.name}" updated successfully!',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to update device: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Delete device
  Future<void> deleteDevice(DeviceModel device) async {
    try {
      isLoading.value = true;

      await ApiService.deleteDevice(device.id);

      // Remove device from list
      devices.removeWhere((d) => d.id == device.id);

      Get.snackbar(
        'Success',
        'Device "${device.name}" deleted successfully!',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to delete device: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Form management methods
  void clearForm() {
    nameController.clear();
    priceController.clear();
    colorController.clear();
    capacityController.clear();
    descriptionController.clear();
  }

  void toggleCreateForm() {
    showCreateForm.value = !showCreateForm.value;
    if (!showCreateForm.value) {
      clearForm();
    }
  }

  // Validation methods
  String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Device name is required';
    }
    if (value.length < 3) {
      return 'Device name must be at least 3 characters';
    }
    return null;
  }

  String? validatePrice(String? value) {
    if (value != null && value.isNotEmpty) {
      final price = double.tryParse(value);
      if (price == null || price < 0) {
        return 'Please enter a valid price';
      }
    }
    return null;
  }

  // Navigation methods
  void goToProfile() {
    Get.snackbar(
      'Info',
      'Profile page coming soon!',
      backgroundColor: Colors.blue,
      colorText: Colors.white,
    );
  }

  void goToSettings() {
    Get.snackbar(
      'Info',
      'Settings page coming soon!',
      backgroundColor: Colors.blue,
      colorText: Colors.white,
    );
  }

  // Logout functionality
  void showLogoutDialog() {
    Get.dialog(
      AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Get.back(); // Close dialog
              _performLogout();
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  void _performLogout() {
    try {
      Get.snackbar(
        'Success',
        'You have been logged out successfully!',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );

      Get.offAllNamed('/sign-in');
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to logout. Please try again.',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  // Logout functionality
  void logout() {
    // Show confirmation dialog
    Get.dialog(
      AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              // Close dialog
              Get.back();

              // Perform logout
              _performLogout();
            },
            child: const Text(
              'Logout',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}
