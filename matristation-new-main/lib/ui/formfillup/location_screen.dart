import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/ui/formfillup/education_carrer_screen.dart';
import 'package:matri_station/widget/custom_dropdown.dart';
import '../../controller/registration_controller.dart';
import '../../widget/custom_app_bar_other_page.dart';
import '../../widget/custom_checkbox.dart';
import '../../widget/custom_text_field.dart';

class LocationScreen extends StatelessWidget {
  final RegistrationController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBarWidget(title: 'Location Details'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomDropdown<String>(
              label: 'Country *',
              selectedValue: controller.selectedCountryController,
              items: const [
                'Argentina',
                'Australia',
                'Brazil',
                'Canada',
                'China',
                'France',
                'Germany',
                'India',
                'Indonesia',
                'Italy',
                'Japan',
                'Republic of Korea',
                'Mexico',
                'Russia',
                'Saudi Arabia',
              ],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'State *',
              selectedValue: controller.selectedStateController,
              items: const [
                'Buenos Aires', // Argentina
                'New South Wales', // Australia
                'São Paulo', // Brazil
                'Ontario', // Canada
                'Guangdong', // China
                'Île-de-France', // France
                'Bavaria', // Germany
                'Karnataka', // India
                'West Java', // Indonesia
                'Lombardy', // Italy
                'Tokyo', // Japan
                'Seoul', // Republic of Korea
                'Mexico City', // Mexico
                'Moscow', // Russia
                'Riyadh', // Saudi Arabia
                'Other',
              ],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'City / District *',
              selectedValue: controller.selectedDistrictCityController,
              items: const [
                'La Plata', // Argentina
                'Sydney', // Australia
                'Campinas', // Brazil
                'Toronto', // Canada
                'Guangzhou', // China
                'Paris', // France
                'Munich', // Germany
                'Bangalore', // India
                'Bandung', // Indonesia
                'Milan', // Italy
                'Shibuya', // Japan
                'Gangnam', // Republic of Korea
                'Guadalajara', // Mexico
                'Moscow City', // Russia
                'Jeddah', // Saudi Arabia
                'Other',
              ],
              itemToString: (val) => val,
            ),
            // CustomTextField(
            //   label: 'Country *',
            //   controller: controller.countryController,
            // ),
            // const SizedBox(height: 16),
            // CustomTextField(
            //   label: 'State *',
            //   controller: controller.stateController,
            // ),
            // const SizedBox(height: 16),
            // CustomTextField(
            //   label: 'City / District *',
            //   controller: controller.cityController,
            // ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'PIN',
              controller: controller.pinController,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'Citizenship',
              controller: controller.citizenshipController,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'Present Address (Google Mapping)',
              controller: controller.presentAddressController,
              maxLines: 3,
            ),
            //const SizedBox(height: 16),
            const SizedBox(height: 34),

// Optional: Section heading
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                'Relocation Preference',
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

            const SizedBox(height: 24),

            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: CustomCheckboxGroup(
                label: 'Willingness to move abroad or relocate',
                value: controller.willingnessToRelocate,
              ),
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
                      if (controller.validateLocation()) {
                        // Here you can call API to submit the form
                        Get.to(() => EducationCareerScreen());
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
