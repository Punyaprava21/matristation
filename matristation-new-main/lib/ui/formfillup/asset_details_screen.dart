import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/registration_controller.dart';
import '../../widget/custom_app_bar_other_page.dart';
import '../../widget/custom_dropdown.dart';
import 'about_yourself_screen.dart';

class AssetDetailsScreen extends StatelessWidget {
  final RegistrationController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBarWidget(title: 'Asset Details'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomDropdown<String>(
              label: 'Agriculture Land *',
              selectedValue: controller.agricultureLand,
              items: const ['Owned', 'Rented', 'Parental', 'None'],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'House/Building *',
              selectedValue: controller.houseBuilding,
              items: const ['Owned', 'Rented', 'Parental', 'None'],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'Commercial Complex *',
              selectedValue: controller.commercialComplex,
              items: const ['Owned', 'Rented', 'Parental', 'None'],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'Two-Wheeler *',
              selectedValue: controller.twoWheeler,
              items: const ['Owned', 'Rented', 'Parental', 'None'],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'Three-Wheeler *',
              selectedValue: controller.threeWheeler,
              items: const ['Owned', 'Rented', 'Parental', 'None'],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'Four-Wheeler *',
              selectedValue: controller.fourWheeler,
              items: const ['Owned', 'Rented', 'Parental', 'None'],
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
                      if (controller.validateAssets()) {
                        Get.to(() => AboutYourselfScreen());
                      } else {
                        Get.snackbar(
                          'Validation Error',
                          'Please fill all required fields: Agriculture Land, House/Building, Commercial Complex, Two-Wheeler, Three-Wheeler, Four-Wheeler',
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: Colors.red,
                          colorText: Colors.white,
                          duration: const Duration(seconds: 5),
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