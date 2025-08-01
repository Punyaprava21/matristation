import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/widget/custom_dropdown.dart';
import '../../controller/registration_controller.dart';
import '../../widget/custom_app_bar_other_page.dart';
import '../../widget/custom_radio_group.dart';
import '../../widget/custom_text_field.dart';
import '../../widget/date_picker_widget.dart';
import 'contact_details_screen.dart';

class BirthDetailsScreen extends StatelessWidget {
  final RegistrationController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBarWidget(title: 'Birth Details'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() => CustomDatePicker(
                  label: "Date of Birth",
                  selectedDate: controller.selectedBirthDate.value,
                  onDateSelected: controller.setDateOfBirth,
                )),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'Age (Auto-Calculated)',
              controller: controller.ageController,
              suffix: 'years',
              enabled: false,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'Birth Place *',
              controller: controller.birthPlaceController,
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'Nakshatra / Star',
              selectedValue: controller.selectedNakshatraController,
              items: const [
                'Ashwini',
                'Bharani',
                'Krittika',
                'Rohini',
                'Mrigashira',
                'Ardra',
                'Punarvasu',
                'Pushya',
                'Ashlesha',
                'Magha',
                'Purva Phalguni',
                'Uttara Phalguni',
                'Hasta',
                'Chitra',
                'Swati',
                'Vishakha',
                'Anuradha',
                'Jyeshtha',
                'Mula',
                'Purva Ashadha',
                'Uttara Ashadha',
                'Shravana',
                'Dhanishta',
                'Shatabhisha',
                'Purva Bhadrapada',
                'Uttara Bhadrapada',
                'Revati',
              ],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'Rasi / Moon Sign (Optional)',
              selectedValue: controller.selectedRasiMoonController,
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
              label: 'Manglik *',
              selectedValue: controller.isManglik,
              items: const ['yes', 'no', "don't_know"],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),
            CustomRadioGroup(
              label: 'Horoscope Privacy Setting',
              options: const ['Visible to all members '],
              selectedValue: controller.horoscopePrivacy,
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
                      if (controller.validateBirthDetails()) {
                        Get.to(() => ContactDetailsScreen());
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
