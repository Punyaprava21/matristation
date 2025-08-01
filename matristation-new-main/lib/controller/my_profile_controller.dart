import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/ui/profile/image_gallery_screen.dart';

import '../models/my_profile_model.dart';
import '../services/my_profile_service/my_profile_service.dart';
import '../services/token_helper.dart';

class MyProfileController extends GetxController {
  var isLoading = false.obs;
  var isUpdating = false.obs;
  var currentImageIndex = 0.obs;
  var profile = Rxn<MyProfileModel>();
  var showMoreProfile = false.obs;


  // Profile images
  var profileImages = <String>[].obs;
  var maxImages = 6;

  // Profile data

  // Form controllers
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final aboutController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    loadProfile();
    loadMyProfile();
  }

  @override
  void onClose() {
    emailController.dispose();
    phoneController.dispose();
    aboutController.dispose();
    super.onClose();
  }

  void toggleMoreProfile(){
    showMoreProfile.value = !showMoreProfile.value;
  }

  void loadMyProfile() {
    isLoading.value = true;

    // Simulate API call
    Future.delayed(Duration(seconds: 1), () {
      profileImages.value = [
        '/placeholder.svg?height=400&width=300&text=nature',
        '/placeholder.svg?height=400&width=300&text=Photo+2',
        '/placeholder.svg?height=400&width=300&text=Photo+3',
        '/placeholder.svg?height=400&width=300&text=Photo+4',
      ];


      isLoading.value = false;
    });
  }


  Future<void> loadProfile() async {
    isLoading.value = true;

    final token = await TokenHelper.getToken(); // 🔑 Get token from shared preferences
    if (token != null) {
      final result = await MyProfileService().fetchMyProfile(token); // ✅ Pass token here
      if (result != null) {
        profile.value = result;
      } else {
        print("❌ Failed to load profile data.");
      }
    } else {
      print("❌ No token found.");
    }

    isLoading.value = false;
  }


  void changeImage(int index) {
    currentImageIndex.value = index;
  }

  void openImageGallery() {
    Get.to(()=>ImageGalleryScreen(), arguments: {
      'images': profileImages.toList(),
      'currentIndex': currentImageIndex.value,
      'canEdit': true,
    });
  }

  void addImage() {
    if (profileImages.length < maxImages) {
      // Simulate image picker
      profileImages.add('/placeholder.svg?height=400&width=300&text=New+Photo+${profileImages.length + 1}');
      Get.snackbar(
        'Photo Added',
        'New photo has been added to your profile',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Color(0xFF4CAF50),
        colorText: Colors.white,
      );
    } else {
      Get.snackbar(
        'Limit Reached',
        'You can add maximum $maxImages photos',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
    }
  }

  void removeImage(int index) {
    if (profileImages.length > 1) {
      profileImages.removeAt(index);
      if (currentImageIndex.value >= profileImages.length) {
        currentImageIndex.value = profileImages.length - 1;
      }
      Get.snackbar(
        'Photo Removed',
        'Photo has been removed from your profile',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } else {
      Get.snackbar(
        'Cannot Remove',
        'You must have at least one photo',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
    }
  }

  void editEmail() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Edit Email',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: 'Email Address',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: Icon(Icons.email),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Get.back(),
                      child: Text('Cancel'),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF4CAF50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text('Update'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void editPhone() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Edit Phone Number',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: phoneController,
                decoration: InputDecoration(
                  labelText: 'Phone Number',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: Icon(Icons.phone),
                ),
                keyboardType: TextInputType.phone,
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Get.back(),
                      child: Text('Cancel'),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {

                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF4CAF50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text('Update'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void editHoroscope() {
    Get.snackbar(
      'Horoscope',
      'Horoscope editing feature coming soon...',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Color(0xFF4CAF50),
      colorText: Colors.white,
    );
  }

  void editAbout() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Edit About Me',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: aboutController,
                decoration: InputDecoration(
                  labelText: 'About Me',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignLabelWithHint: true,
                ),
                maxLines: 4,
                maxLength: 500,
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Get.back(),
                      child: Text('Cancel'),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {

                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF4CAF50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text('Update'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void editSection(String sectionName) {
    Get.snackbar(
      'Edit $sectionName',
      '$sectionName editing feature coming soon...',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Color(0xFF4CAF50),
      colorText: Colors.white,
    );
  }
}