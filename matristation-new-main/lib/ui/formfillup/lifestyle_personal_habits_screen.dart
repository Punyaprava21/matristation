import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/widget/custom_dropdown.dart';
import '../../controller/registration_controller.dart';
import '../../widget/custom_app_bar_other_page.dart';
import '../../widget/custom_checkbox.dart';
import 'asset_details_screen.dart';

class LifestyleScreen extends StatelessWidget {
  final RegistrationController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBarWidget(title: 'Lifestyle Details'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomDropdown<String>(
              label: 'Body Type *',
              selectedValue: controller.bodyType,
              items: const ['Slim', 'Average', 'Athletic', 'Heavy'],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'Complexion *',
              selectedValue: controller.complexion,
              items: const ['Very Fair', 'Fair', 'Wheatish', 'Dark'],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'Eating Habit *',
              selectedValue: controller.eatingHabit,
              items: const ['Veg', 'Non-Veg', 'Eggetarian', 'Vegan', 'Jain'],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),
            CustomCheckboxGroup(
              label: 'Smoke Habit',
              value: controller.smokeHabit,
            ),
            const SizedBox(height: 16),
            CustomCheckboxGroup(
              label: 'Drink Habit',
              value: controller.drinkHabit,
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'Hobbies',
              selectedValue: controller.hobbies,
              items: const [
                'Reading',
                'Traveling',
                'Cooking',
                'Gaming',
                'Sports',
                'Music',
                'Art',
                'Photography'
              ],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'Interests',
              selectedValue: controller.interests,
              items: const [
                'Technology',
                'Movies',
                'Fitness',
                'Fashion',
                'Books',
                'Nature',
                'Food',
                'Adventure'
              ],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'Languages Known ',
              selectedValue: controller.languagesKnown,
              items: const [
                'English',
                'Hindi',
                'Tamil',
                'Telugu',
                'Malayalam',
                'Kannada',
                'Bengali',
                'Gujarati'
              ],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Get.back(),
                    child: const Text('BACK'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      if (controller.validateLifestyle()) {
                        Get.to(() => AssetDetailsScreen());
                      } else {
                        Get.snackbar(
                          'Validation Error',
                          'Please fill all required fields',
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: Colors.red,
                          colorText: Colors.white,
                        );
                      }
                    },
                    child: const Text('NEXT'),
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
