import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditScreenController extends GetxController {
  var fullNameController = TextEditingController();
  var selectedGender = ''.obs;
  var selectedMaritalStatus = ''.obs;
  var bioController = TextEditingController();

  @override
  void onInit() {
    // Pre-fill with existing data (example values, replace with actual data)
    fullNameController.text = 'John Doe';
    selectedGender.value = 'male';
    selectedMaritalStatus.value = 'never_married';
    bioController.text = 'Looking for a kind and understanding partner.';
    super.onInit();
  }

  bool validateProfile() {
    print('Validating Edit Profile:');
    print('Full Name: ${fullNameController.text}');
    print('Gender: ${selectedGender.value}');
    print('Marital Status: ${selectedMaritalStatus.value}');

    bool isValid = fullNameController.text.isNotEmpty &&
        selectedGender.value.isNotEmpty &&
        selectedMaritalStatus.value.isNotEmpty;

    if (!isValid) {
      if (fullNameController.text.isEmpty)
        print('Validation failed: Full Name is empty');
      if (selectedGender.value.isEmpty)
        print('Validation failed: Gender is empty');
      if (selectedMaritalStatus.value.isEmpty)
        print('Validation failed: Marital Status is empty');
    }

    return isValid;
  }

  void saveProfile() {
    if (validateProfile()) {
      // Simulate saving profile (replace with actual save logic, e.g., API call)
      print('Saving profile:');
      print('Full Name: ${fullNameController.text}');
      print('Gender: ${selectedGender.value}');
      print('Marital Status: ${selectedMaritalStatus.value}');
      print('Bio: ${bioController.text}');

      Get.snackbar(
        'Success',
        'Profile updated successfully!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
      Get.back(); // Navigate back or to dashboard
    } else {
      Get.snackbar(
        'Validation Error',
        'Please fill all required fields: Full Name, Gender, Marital Status',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 5),
      );
    }
  }

  @override
  void onClose() {
    fullNameController.dispose();
    bioController.dispose();
    super.onClose();
  }
}
