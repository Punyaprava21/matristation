import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/editprofile_controller.dart';
import 'package:matri_station/widget/custom_app_bar_other_page.dart';
import 'package:matri_station/widget/custom_dropdown.dart';
import 'package:matri_station/widget/custom_text_field.dart';

class EditScreen extends StatelessWidget {
  const EditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final EditScreenController controller = Get.put(EditScreenController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBarWidget(
        title: 'Edit Profile',
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Picture Section
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.grey[200],
                    child: Icon(
                      Icons.person,
                      size: 50,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () {
                      // Placeholder for profile picture upload
                      Get.snackbar(
                        'Info',
                        'Profile picture upload not implemented yet',
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: Colors.blue,
                        colorText: Colors.white,
                      );
                    },
                    child: const Text(
                      'Change Profile Picture',
                      style: TextStyle(
                        color: Color(0xFF4CAF50),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Basic Details Section
            Text(
              'Basic Details',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'Full Name *',
              controller: controller.fullNameController,
              isBold: true,
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'Gender *',
              selectedValue: controller.selectedGender,
              items: const ['male', 'female', 'other'],
              itemToString: (val) => val.capitalizeFirst!,
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'Marital Status *',
              selectedValue: controller.selectedMaritalStatus,
              items: const [
                'never_married',
                'divorced',
                'widowed',
                'separated'
              ],
              itemToString: (val) => val.replaceAll('_', ' ').capitalizeFirst!,
            ),
            const SizedBox(height: 24),
            // About Me Section
            Text(
              'About Me',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'Bio',
              controller: controller.bioController,
              maxLines: 4,
              hint: 'Tell us about yourself...',
            ),
            const SizedBox(height: 32),
            // Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Get.back(),
                    child: const Text('CANCEL'),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF4CAF50)),
                      foregroundColor: const Color(0xFF4CAF50),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: controller.saveProfile,
                    child: const Text('SAVE'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4CAF50),
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}