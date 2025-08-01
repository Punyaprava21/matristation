import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/widget/custom_dropdown.dart';
import '../../controller/registration_controller.dart';
import '../../widget/custom_app_bar_other_page.dart';

import 'location_screen.dart';

class ReligionCasteScreen extends StatelessWidget {
  final RegistrationController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBarWidget(title: 'Religion Details'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomDropdown<String>(
              label: 'Religion *',
              selectedValue: controller.selectedReligionController,
              items: const [
                'Aries (Mesha)',
                'Taurus (Vrishabha)',
                'Gemini (Mithuna)',
                'Cancer (Karka)',
                'Leo (Simha)',
                'Virgo (Kanya)',
                'Libra (Tula)',
                'Scorpio (Vrishchika)',
                'Sagittarius (Dhanu)',
                'Capricorn (Makara)',
                'Aquarius (Kumbha)',
                'Pisces (Meena)',
              ],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),

            CustomDropdown<String>(
              label: 'Caste *',
              selectedValue: controller.selectedReligionController,
              items: const [
                'Aries (Mesha)',
                'Taurus (Vrishabha)',
                'Gemini (Mithuna)',
                'Cancer (Karka)',
                'Leo (Simha)',
                'Virgo (Kanya)',
                'Libra (Tula)',
                'Scorpio (Vrishchika)',
                'Sagittarius (Dhanu)',
                'Capricorn (Makara)',
                'Aquarius (Kumbha)',
                'Pisces (Meena)',
              ],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'Sub Caste',
              selectedValue: controller.selectedReligionController,
              items: const [
                'Aries (Mesha)',
                'Taurus (Vrishabha)',
                'Gemini (Mithuna)',
                'Cancer (Karka)',
                'Leo (Simha)',
                'Virgo (Kanya)',
                'Libra (Tula)',
                'Scorpio (Vrishchika)',
                'Sagittarius (Dhanu)',
                'Capricorn (Makara)',
                'Aquarius (Kumbha)',
                'Pisces (Meena)',
              ],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'Gothra (Optional)',
              selectedValue: controller.selectedReligionController,
              items: const [
                'Aries (Mesha)',
                'Taurus (Vrishabha)',
                'Gemini (Mithuna)',
                'Cancer (Karka)',
                'Leo (Simha)',
                'Virgo (Kanya)',
                'Libra (Tula)',
                'Scorpio (Vrishchika)',
                'Sagittarius (Dhanu)',
                'Capricorn (Makara)',
                'Aquarius (Kumbha)',
                'Pisces (Meena)',
              ],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'Gothra (Optional)',
              selectedValue: controller.selectedReligionController,
              items: const [
                'Aries (Mesha)',
                'Taurus (Vrishabha)',
                'Gemini (Mithuna)',
                'Cancer (Karka)',
                'Leo (Simha)',
                'Virgo (Kanya)',
                'Libra (Tula)',
                'Scorpio (Vrishchika)',
                'Sagittarius (Dhanu)',
                'Capricorn (Makara)',
                'Aquarius (Kumbha)',
                'Pisces (Meena)',
              ],
              itemToString: (val) => val,
            ),

            // CustomTextField(
            //   label: 'Religion *',
            //   controller: controller.religionController,
            // ),
            // const SizedBox(height: 16),

            // CustomTextField(
            //   label: 'Caste *',
            //   controller: controller.casteController,
            // ),
            // const SizedBox(height: 16),

            // CustomTextField(
            //   label: 'Sub Caste',
            //   controller: controller.subCasteController,
            // ),
            // const SizedBox(height: 16),

            // CustomTextField(
            //   label: 'Gothra (Optional)',
            //   controller: controller.gothraController,
            // ),
            // const SizedBox(height: 16),

            // CustomTextField(
            //   label: 'Mother Tongue *',
            //   controller: controller.motherTongueController,
            // ),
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
                      if (controller.validateReligionCaste()) {
                        Get.to(() => LocationScreen());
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
