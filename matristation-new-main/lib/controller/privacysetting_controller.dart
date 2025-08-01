import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PrivacySettingController extends GetxController {
  // Privacy settings
  final RxBool profileVisibleToAll = true.obs;
  final RxBool photosVisibleToVerified = false.obs;
  final RxBool messagesFromAll = true.obs;

  // Save privacy settings
  void saveSettings() {
    Get.snackbar(
      'Settings Saved',
      'Your privacy settings have been updated!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF4CAF50), // Green for success
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
    // TODO: Implement API call to save privacy settings
    Get.back(); // Return to previous screen
  }

  // Toggle methods
  void toggleProfileVisibility(bool value) => profileVisibleToAll.value = value;
  void togglePhotoVisibility(bool value) => photosVisibleToVerified.value = value;
  void toggleMessagePermission(bool value) => messagesFromAll.value = value;
}