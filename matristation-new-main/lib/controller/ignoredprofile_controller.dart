import 'package:flutter/material.dart';
import 'package:get/get.dart';

class IgnoredProfileController extends GetxController {
  // Reactive list of ignored profiles
  var ignoredProfiles = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Mock data for ignored profiles
    fetchIgnoredProfiles();
  }

  void fetchIgnoredProfiles() {
    // Simulate fetching data
    ignoredProfiles.assignAll([
      {
        'id': '1',
        'name': 'Priya Sharma',
        'age': '28',
        'occupation': 'Software Engineer',
      },
      {
        'id': '2',
        'name': 'Rahul Verma',
        'age': '32',
        'occupation': 'Doctor',
      },
      {
        'id': '3',
        'name': 'Anjali Patel',
        'age': '25',
        'occupation': 'Teacher',
      },
    ]);
  }

  void unignoreProfile(String profileId) {
    // Remove profile from ignored list
    ignoredProfiles.removeWhere((profile) => profile['id'] == profileId);
    Get.snackbar(
      'Success',
      'Profile unignored successfully',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }
}
