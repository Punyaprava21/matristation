import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CallPreferenceController extends GetxController {
  // Reactive variables for call preferences
  var preferredCallTime = ''.obs; // e.g., Morning, Afternoon
  var isAvailableForCalls = false.obs; // Availability status

  // Dropdown options for preferred call time
  final List<String> callTimeOptions = [
    'Morning (8 AM - 12 PM)',
    'Afternoon (12 PM - 4 PM)',
    'Evening (4 PM - 8 PM)',
    'Night (8 PM - 10 PM)',
    'Any Time',
  ];

  bool validatePreferences() {
    if (preferredCallTime.isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please select a preferred call time',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }
    return true;
  }

  void savePreferences() {
    if (validatePreferences()) {
      // Mock save action (replace with API call in real app)
      Get.snackbar(
        'Success',
        'Call preferences saved successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      // Navigate back
      Get.back();
    }
  }
}