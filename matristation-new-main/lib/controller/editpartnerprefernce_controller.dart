import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditPartnerPreferenceController extends GetxController {
  // Form fields
  final RxString minAge = '18'.obs;
  final RxString maxAge = '60'.obs;
  final RxString gender = ''.obs;
  final RxString location = ''.obs;
  final RxString maritalStatus = ''.obs;
  final RxDouble minHeight = 150.0.obs; // in cm
  final RxDouble maxHeight = 200.0.obs; // in cm

  // Available options
  final List<String> genders = ['Male', 'Female', 'Other', 'Any'];
  final List<String> maritalStatuses = ['Never Married', 'Divorced', 'Widowed', 'Any'];

  // Form key for validation
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Update field values
  void updateMinAge(String value) => minAge.value = value;
  void updateMaxAge(String value) => maxAge.value = value;
  void updateGender(String value) => gender.value = value;
  void updateLocation(String value) => location.value = value;
  void updateMaritalStatus(String value) => maritalStatus.value = value;
  void updateHeightRange(double min, double max) {
    minHeight.value = min;
    maxHeight.value = max;
  }

  // Save partner preferences
  void savePreferences() {
    if (formKey.currentState?.validate() ?? false) {
      Get.snackbar(
        'Preferences Updated',
        'Your partner preferences have been saved!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF4CAF50),
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      // TODO: Implement API call to save preferences
      Get.back(); // Return to previous screen
    } else {
      Get.snackbar(
        'Error',
        'Please fill all required fields correctly.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
    }
  }

  // Form validation
  String? validateField(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field cannot be empty';
    }
    return null;
  }
}