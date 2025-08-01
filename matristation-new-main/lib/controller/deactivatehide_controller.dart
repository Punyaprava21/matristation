import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DeactivateHideController extends GetxController {
  // Reactive variable for selected action
  var selectedAction = ''.obs; // 'Hide' or 'Deactivate'
  var hideDuration = ''.obs; // e.g., '1 Week', '1 Month'

  // Options for actions and durations
  final List<String> actionOptions = ['Hide', 'Deactivate'];
  final List<String> hideDurationOptions = ['1 Week', '1 Month'];

  bool validateSelection() {
    if (selectedAction.isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please select an action',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }
    if (selectedAction.value == 'Hide' && hideDuration.isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please select a hide duration',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }
    return true;
  }

  void confirmAction() {
    if (validateSelection()) {
      Get.defaultDialog(
        title: 'Confirm Action',
        middleText:
            'Are you sure you want to ${selectedAction.value.toLowerCase()} your account?${selectedAction.value == 'Hide' ? ' Duration: $hideDuration' : ''}',
        textConfirm: 'Yes',
        textCancel: 'No',
        confirmTextColor: Colors.white,
        buttonColor: const Color(0xFF4CAF50),
        cancelTextColor: Colors.red,
        onConfirm: () {
          // Mock action (replace with API call in real app)
          Get.snackbar(
            'Success',
            '${selectedAction.value} action completed',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
          Get.back(); // Close dialog
          Get.back(); 
        },
        onCancel: () => Get.back(), // Close dialog
      );
    }
  }
}