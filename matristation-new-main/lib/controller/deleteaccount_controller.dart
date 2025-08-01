import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DeleteAccountController extends GetxController {
  var deletionReason = ''.obs;

  final List<String> reasonOptions = [
    'Not finding suitable matches',
    'Privacy concerns',
    'Found a partner',
    'Other',
  ];

  bool validateSelection() {
    if (deletionReason.isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please select a reason for deletion',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }
    return true;
  }

  void confirmDeletion() {
    if (validateSelection()) {
      Get.defaultDialog(
        title: 'Confirm Account Deletion',
        middleText:
            'Are you sure you want to delete your account? Reason: $deletionReason. This action is irreversible.',
        textConfirm: 'Yes, Delete',
        textCancel: 'No',
        confirmTextColor: Colors.white,
        buttonColor: const Color(0xFF4CAF50),
        cancelTextColor: Colors.red,
        onConfirm: () {
          Get.snackbar(
            'Success',
            'Account deletion request submitted',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
          Get.back();
          Get.back();
        },
        onCancel: () => Get.back(),
      );
    }
  }
}
