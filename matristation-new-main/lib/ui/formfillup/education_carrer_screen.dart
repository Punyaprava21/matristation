import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/widget/custom_dropdown.dart';
import '../../controller/registration_controller.dart';
import '../../widget/custom_app_bar_other_page.dart';

import '../../widget/custom_text_field.dart';
import 'family_details_screen.dart';

class EducationCareerScreen extends StatelessWidget {
  final RegistrationController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBarWidget(title: 'Education Details'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomDropdown<String>(
              label: 'Highest Qualification *',
              selectedValue: controller.selectedhighestqualificationController,
              items: const [
                'High School',
                'Diploma',
                'Bachelor\'s Degree',
                'Master\'s Degree',
                'PhD',
                'MBBS',
                'B.Tech',
                'MBA',
                'CA',
                'LLB',
                'Other',
              ],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'Institution Name *',
              selectedValue: controller.selectedinstitutionNameController,
              items: const [
                'Springfield University',
                'Central College',
                'National Institute of Technology',
                'Global Business School',
                'City Medical College',
                'State Law Academy',
                'Premier Engineering Institute',
                'Metropolitan University',
                'Other',
              ],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    label: 'Additional Degrees',
                    controller: controller.additionalDegreesController,
                  ),
                ),
                const SizedBox(width: 8),
                TextButton.icon(
                  onPressed: () {
                    // Add another degree functionality
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Add another'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'Employed In *',
              selectedValue: controller.selectedEmployedInController,
              items: const [
                'Govt.',
                'Private',
                'Business',
                'Not Working',
                'Other'
              ],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'Organization',
              selectedValue: controller.selectedOrganizationController,
              items: const [
                'TechCorp Solutions',
                'Global Enterprises',
                'City Bank',
                'HealthCare Systems',
                'Innovate Industries',
                'Legal Associates',
                'Education Network',
                'Not Employed',
                'Other',
              ],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'Designation',
              selectedValue: controller.selectedDesignationController,
              items: const [
                'Software Engineer',
                'Manager',
                'Analyst',
                'Doctor',
                'Lawyer',
                'Teacher',
                'Consultant',
                'Not Employed',
                'Other',
              ],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Currency Type',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey[700],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Obx(() => DropdownButtonFormField<String>(
                            value: controller.currencyType.value,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 12),
                            ),
                            items: ['INR', 'USD', 'EUR', 'GBP'].map((currency) {
                              return DropdownMenuItem(
                                value: currency,
                                child: Text(currency),
                              );
                            }).toList(),
                            onChanged: (value) {
                              controller.currencyType.value = value!;
                            },
                          )),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 3,
                  child: CustomTextField(
                    label: 'Annual Income',
                    controller: controller.annualIncomeController,
                    keyboardType: TextInputType.number,
                    prefix: '₹',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                'Income Privacy',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade800,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Divider(
              color: Colors.grey.shade400,
              thickness: 1,
              height: 1,
            ),
            const SizedBox(height: 20),
            Obx(() => Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text(
                      'Keep this private',
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    subtitle: const Text(
                      'Income will not be visible to others',
                      style: TextStyle(color: Colors.black54),
                    ),
                    value: controller.keepIncomePrivate.value,
                    onChanged: (value) {
                      controller.keepIncomePrivate.value = value!;
                    },
                    activeColor: const Color(0xFF4CAF50),
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                )),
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
                      if (controller.validateEducationCareer()) {
                        Get.to(() => FamilyDetailsScreen());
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
