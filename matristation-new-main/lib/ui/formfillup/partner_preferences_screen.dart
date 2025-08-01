import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/partner_preference_controller.dart';
import 'package:matri_station/ui/formfillup/upload_photo_screen.dart';
import 'package:matri_station/widget/custom_dropdown.dart';
import '../../widget/custom_app_bar_other_page.dart';
import '../../widget/custom_text_field.dart';

class PartnerPreferencesScreen extends StatelessWidget {
  final PartnerPreferencesController controller =
      Get.put(PartnerPreferencesController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBarWidget(title: 'Partner Preferences'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue[200]!),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.blue[700]),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Your matches will be visible based on your preferences',
                      style: TextStyle(
                        color: Colors.blue[700],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 1. Basic Details Section
            _buildSectionHeader('1. Basic Details'),
            const SizedBox(height: 16),
// AGE FROM & AGE TO
            Row(
              children: [
                Expanded(
                  child: CustomDropdown<String>(
                    label: 'Age From',
                    selectedValue: controller.partnerAgeFrom,
                    items: [
                      'Any',
                      ...List.generate(43, (index) => (18 + index).toString())
                    ],
                    // 18 to 60
                    itemToString: (val) => val,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CustomDropdown<String>(
                    label: 'Age To',
                    selectedValue: controller.partnerAgeTo,
                    items: [
                      'Any',
                      ...List.generate(43, (index) => (18 + index).toString())
                    ], // 18 to 60
                    itemToString: (val) => val,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

// HEIGHT FROM & HEIGHT TO
            Row(
              children: [
                Expanded(
                  child: CustomDropdown<String>(
                    label: 'Height From ',
                    selectedValue: controller.partnerHeightFrom,
                    items: [
                      'Any',
                      ...List.generate(13, (index) {
                        int cm = 140 + (index * 5);
                        int feet = (cm / 30.48).floor();
                        int inches = (((cm / 30.48) - feet) * 12).round();
                        return '$cm cm / $feet\'$inches"';
                      }),
                    ],
                    itemToString: (val) => val,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CustomDropdown<String>(
                    label: 'Height To ',
                    selectedValue: controller.partnerHeightTo,
                    items: [
                      'Any',
                      ...List.generate(13, (index) {
                        int cm = 140 + (index * 5);
                        int feet = (cm / 30.48).floor();
                        int inches = (((cm / 30.48) - feet) * 12).round();
                        return '$cm cm / $feet\'$inches"';
                      }),
                    ],
                    itemToString: (val) => val,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            _buildMultiSelectField(
              'Marital Status',
              ['Never Married', 'Divorced', 'Widowed', 'Separated'],
              controller.partnerMaritalStatus,
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'Have Children *',
              selectedValue: controller.partnerHaveChildren,
              items: const ['Any', 'Yes', 'No'],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),

            // CustomTextField(
            //   label: 'Mother Tongue',
            //   controller: controller.partnerMotherTongueController,
            //   hint: 'e.g., Hindi, English, Tamil',
            // ),
            CustomDropdown<String>(
              label: 'Mother Tongue',
              selectedValue: controller.partnerMotherTongue,
              items: const ['Any', ' Hindi', 'English', 'Tamil'],
              itemToString: (val) => val,
            ),

            const SizedBox(height: 16),

            CustomDropdown<String>(
              label: 'Physical Status *',
              selectedValue: controller.partnerPhysicalStatus,
              items: const ['Any', 'Normal', 'Physically Challenged'],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 24),

            // 2. Religion & Caste Section
            _buildSectionHeader('2. Religion & Caste'),
            const SizedBox(height: 16),

            // CustomTextField(
            //   label: 'Religion',
            //   controller: controller.partnerReligionController,
            //   hint: 'e.g., Hindu, Muslim, Christian, Sikh',
            // ),
            CustomDropdown<String>(
              label: 'Religion',
              selectedValue: controller.partnerReligion,
              items: const ['Any', 'Hindu', 'Muslim', ' Christian', ' Sikh'],
              itemToString: (val) => val,
            ),

            const SizedBox(height: 16),

            CustomDropdown<String>(
              label: 'Caste',
              selectedValue: controller.partnerCaste,
              items: const [
                'Any',
                'Brahmin',
                'Kshatriya',
                'Vaishya',
                'Shudra',
                'Muslim',
                'Christian',
                'Sikh',
                'Other',
              ],
              itemToString: (val) => val,
            ),

            const SizedBox(height: 16),

            CustomDropdown<String>(
              label: 'Subcaste',
              selectedValue: controller.partnerSubcaste,
              items: const [
                'Any',
                'Iyer',
                'Iyengar',
                'Rajput',
                'Sunni',
                'Shia',
                'Roman Catholic',
                'Protestant',
                'Other',
              ],
              itemToString: (val) => val,
            ),

            const SizedBox(height: 16),

            CustomDropdown<String>(
              label: 'Star',
              selectedValue: controller.partnerStar,
              items: const [
                'Any',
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
                'Moola',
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
              label: 'Dosham *',
              selectedValue: controller.partnerDosham,
              items: const [
                'Any',
                'Yes',
                'No',
                "Don't Know",
              ],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 24),

            // 3. Education & Career Section
            _buildSectionHeader('3. Education & Career'),
            const SizedBox(height: 16),

            // CustomTextField(
            //   label: 'Education',
            //   controller: controller.partnerEducationController,
            //   hint: 'e.g., Graduate, Post Graduate, Professional',
            // ),
            CustomDropdown<String>(
              label: 'Education',
              selectedValue: controller.partnerEducation,
              items: const [
                'Any'
                    ' Graduate',
                ' Post Graduate',
                'Professional'
              ],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),

            // CustomTextField(
            //   label: 'Employment Type',
            //   controller: controller.partnerEmploymentTypeController,
            //   hint: 'e.g., Government, Private, Business, Self-employed',
            // ),

            CustomDropdown<String>(
              label: 'Employment Type',
              selectedValue: controller.partnerEmploymentType,
              items: const [
                'Any'
                    'Government',
                ' Private',
                'Business',
                ' Self-employed'
              ],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),

            CustomTextField(
              label: 'Annual Income',
              controller: controller.partnerAnnualIncomeController,
              prefix: '₹',
              keyboardType: TextInputType.number,
              hint: 'Minimum expected income',
            ),
            const SizedBox(height: 24),

            // 4. Location Section
            _buildSectionHeader('4. Location'),
            const SizedBox(height: 16),

            // COUNTRY
            CustomDropdown<String>(
              label: 'Country',
              selectedValue: controller.partnerCountry,
              items: const [
                'Any',
                'India',
                'USA',
                'Canada',
                'UK',
                'Australia',
                'UAE',
                'Germany',
                'Singapore',
                'Other',
              ],
              itemToString: (val) => val,
            ),

            const SizedBox(height: 16),

// STATE
            CustomDropdown<String>(
              label: 'State',
              selectedValue: controller.partnerState,
              items: const [
                'Any',
                'Odisha',
                'Maharashtra',
                'Tamil Nadu',
                'Karnataka',
                'Delhi',
                'West Bengal',
                'Kerala',
                'Gujarat',
                'Punjab',
                'Other',
              ],
              itemToString: (val) => val,
            ),

            const SizedBox(height: 16),

// CITY / DISTRICT
            CustomDropdown<String>(
              label: 'City/District Preference',
              selectedValue: controller.partnerCity,
              items: const [
                'Any',
                'Bhubaneswar',
                'Mumbai',
                'Chennai',
                'Bangalore',
                'Delhi',
                'Kolkata',
                'Hyderabad',
                'Ahmedabad',
                'Cuttack',
                'Other',
              ],
              itemToString: (val) => val,
            ),

            const SizedBox(height: 24),

            // 5. Lifestyle & Personal Habits Section
            _buildSectionHeader('5. Lifestyle & Personal Habits'),
            const SizedBox(height: 16),

            CustomDropdown<String>(
              label: 'Eating Habit *',
              selectedValue: controller.partnerEatingHabit,
              items: const [
                'Any',
                'Veg',
                'Non-Veg',
                'Eggetarian',
                'Vegan',
                'Jain',
              ],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'Smoking Habit',
              selectedValue: controller.partnerSmokingHabit,
              items: const ['Any', 'Yes', 'No'],
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'Drinking Habit',
              selectedValue: controller.partnerDrinkingHabit,
              items: const ['Any', 'Yes', 'No'],
              itemToString: (val) => val,
            ),

            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'Lifestyle Habits',
              selectedValue: controller.partnerLifestyleHabits,
              items: const [
                'Any',
                'Non-smoker & Non-drinker',
                'Occasional drinker',
                'Occasional smoker',
                'Smoker',
                'Drinker',
                'Vegetarian',
                'Non-vegetarian',
                'Eggetarian',
                'Vegan',
              ],
              itemToString: (val) => val,
            ),

            // CustomTextField(
            //   label: 'Lifestyle Habits',
            //   controller: controller.partnerLifestyleHabitsController,
            //   maxLines: 2,
            //   hint: 'Any specific lifestyle preferences',
            // ),

            const SizedBox(height: 24),

            // 6. Expectations Section
            _buildSectionHeader('6. Expectations'),
            const SizedBox(height: 16),

            CustomTextField(
              label: 'Other Expectations',
              controller: controller.partnerOtherExpectationsController,
              maxLines: 3,
              hint:
                  'Describe any other specific expectations from your partner...',
            ),
            const SizedBox(height: 24),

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
                      Get.to(() => UploadPhotoScreen());
                    },
                    child: const Text('SUBMIT'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: Color(0xFF4CAF50),
      ),
    );
  }

  Widget _buildMultiSelectField(
      String label, List<String> options, RxList<String> selectedValues) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: options.map((option) {
            final isSelected = selectedValues.contains(option);
            return FilterChip(
              label: Text(option),
              selected: isSelected,
              onSelected: (selected) {
                if (selected) {
                  selectedValues.add(option);
                } else {
                  selectedValues.remove(option);
                }
              },
              selectedColor: const Color(0xFF4CAF50).withOpacity(0.2),
              checkmarkColor: const Color(0xFF4CAF50),
              backgroundColor: Colors.grey[100],
              side: BorderSide(
                color: isSelected ? const Color(0xFF4CAF50) : Colors.grey[300]!,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  void _showCompletionDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green[600], size: 28),
              const SizedBox(width: 8),
              const Text('Registration Complete!'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Congratulations! Your matrimonial profile has been successfully created with all preferences.',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.green[200]!),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'What\'s Next?',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.green[700],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '• Browse and connect with matches\n'
                      '• Complete verification for better visibility\n'
                      '• Update your preferences anytime\n'
                      '• Start your journey to find your perfect partner',
                      style: TextStyle(
                        color: Colors.green[700],
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                Get.snackbar(
                  'Welcome!',
                  'Your profile is now live. Start exploring matches!',
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.green,
                  colorText: Colors.white,
                  duration: const Duration(seconds: 3),
                );
                // Navigate to main app or dashboard
              },
              child: const Text('Start Exploring'),
            ),
          ],
        );
      },
    );
  }
}


// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:matri_station/controller/partner_preference_controller.dart';
// import 'package:matri_station/ui/formfillup/upload_photo_screen.dart';
// import '../../widget/custom_app_bar_other_page.dart';
// import '../../widget/custom_dropdown.dart';
// import '../../widget/custom_text_field.dart';

// class PartnerPreferencesScreen extends StatelessWidget {
//   final PartnerPreferencesController controller = Get.put(PartnerPreferencesController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: const CustomAppBarWidget(title: 'Partner Preferences'),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Container(
//               padding: const EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                 color: Colors.blue[50],
//                 borderRadius: BorderRadius.circular(8),
//                 border: Border.all(color: Colors.blue[200]!),
//               ),
//               child: Row(
//                 children: [
//                   Icon(Icons.info_outline, color: Colors.blue[700]),
//                   const SizedBox(width: 8),
//                   Expanded(
//                     child: Text(
//                       'Your matches will be visible based on your preferences',
//                       style: TextStyle(
//                         color: Colors.blue[700],
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 24),
//             // 1. Basic Details Section
//             _buildSectionHeader('1. Basic Details'),
//             const SizedBox(height: 16),
//             Row(
//               children: [
//                 Expanded(
//                   child: CustomTextField(
//                     label: 'Age From',
//                     controller: controller.partnerAgeFromController,
//                     keyboardType: TextInputType.number,
//                     suffix: 'years',
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//                 Expanded(
//                   child: CustomTextField(
//                     label: 'Age To',
//                     controller: controller.partnerAgeToController,
//                     keyboardType: TextInputType.number,
//                     suffix: 'years',
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16),
//             Row(
//               children: [
//                 Expanded(
//                   child: CustomTextField(
//                     label: 'Height From',
//                     controller: controller.partnerHeightFromController,
//                     keyboardType: TextInputType.number,
//                     suffix: 'cm / ft-in',
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//                 Expanded(
//                   child: CustomTextField(
//                     label: 'Height To',
//                     controller: controller.partnerHeightToController,
//                     keyboardType: TextInputType.number,
//                     suffix: 'cm / ft-in',
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16),
//             _buildMultiSelectField(
//               'Marital Status',
//               ['Never Married', 'Divorced', 'Widowed', 'Separated'],
//               controller.partnerMaritalStatus,
//             ),
//             const SizedBox(height: 16),
//             CustomDropdown<String>(
//               label: 'Have Children *',
//               selectedValue: controller.partnerHaveChildren,
//               items: const ['Any', 'Yes', 'No'],
//               itemToString: (val) => val,
//             ),
//             const SizedBox(height: 16),
//             CustomTextField(
//               label: 'Mother Tongue',
//               controller: controller.partnerMotherTongueController,
//               hint: 'e.g., Hindi, English, Tamil',
//             ),
//             const SizedBox(height: 16),
//             CustomDropdown<String>(
//               label: 'Physical Status *',
//               selectedValue: controller.partnerPhysicalStatus,
//               items: const ['Any', 'Normal', 'Physically Challenged'],
//               itemToString: (val) => val,
//             ),
//             const SizedBox(height: 24),
//             // 2. Religion & Caste Section
//             _buildSectionHeader('2. Religion & Caste'),
//             const SizedBox(height: 16),
//             CustomTextField(
//               label: 'Religion',
//               controller: controller.partnerReligionController,
//               hint: 'e.g., Hindu, Muslim, Christian, Sikh',
//             ),
//             const SizedBox(height: 16),
//             CustomTextField(
//               label: 'Caste',
//               controller: controller.partnerCasteController,
//             ),
//             const SizedBox(height: 16),
//             CustomTextField(
//               label: 'Subcaste',
//               controller: controller.partnerSubcasteController,
//             ),
//             const SizedBox(height: 16),
//             CustomTextField(
//               label: 'Star',
//               controller: controller.partnerStarController,
//               hint: 'Nakshatra preference',
//             ),
//             const SizedBox(height: 16),
//             CustomDropdown<String>(
//               label: 'Dosham *',
//               selectedValue: controller.partnerDosham,
//               items: const ['Any', 'Yes', 'No', "Don't Know"],
//               itemToString: (val) => val,
//             ),
//             const SizedBox(height: 24),
//             // 3. Education & Career Section
//             _buildSectionHeader('3. Education & Career'),
//             const SizedBox(height: 16),
//             CustomTextField(
//               label: 'Education',
//               controller: controller.partnerEducationController,
//               hint: 'e.g., Graduate, Post Graduate, Professional',
//             ),
//             const SizedBox(height: 16),
//             CustomTextField(
//               label: 'Employment Type',
//               controller: controller.partnerEmploymentTypeController,
//               hint: 'e.g., Government, Private, Business, Self-employed',
//             ),
//             const SizedBox(height: 16),
//             CustomTextField(
//               label: 'Annual Income',
//               controller: controller.partnerAnnualIncomeController,
//               prefix: '₹',
//               keyboardType: TextInputType.number,
//               hint: 'Minimum expected income',
//             ),
//             const SizedBox(height: 24),
//             // 4. Location Section
//             _buildSectionHeader('4. Location'),
//             const SizedBox(height: 16),
//             CustomTextField(
//               label: 'Country',
//               controller: controller.partnerCountryController,
//               hint: 'Preferred country',
//             ),
//             const SizedBox(height: 16),
//             CustomTextField(
//               label: 'State',
//               controller: controller.partnerStateController,
//               hint: 'Preferred state',
//             ),
//             const SizedBox(height: 16),
//             CustomTextField(
//               label: 'City/District Preference',
//               controller: controller.partnerCityController,
//               hint: 'Preferred cities or districts',
//             ),
//             const SizedBox(height: 24),
//             // 5. Lifestyle & Personal Habits Section
//             _buildSectionHeader('5. Lifestyle & Personal Habits'),
//             const SizedBox(height: 16),
//             CustomDropdown<String>(
//               label: 'Eating Habit *',
//               selectedValue: controller.partnerEatingHabit,
//               items: const ['Any', 'Veg', 'Non-Veg', 'Eggetarian', 'Vegan', 'Jain'],
//               itemToString: (val) => val,
//             ),
//             const SizedBox(height: 16),
//             CustomDropdown<String>(
//               label: 'Smoking Habit',
//               selectedValue: controller.partnerSmokingHabit,
//               items: const ['Any', 'Yes', 'No'],
//               itemToString: (val) => val,
//             ),
//             const SizedBox(height: 16),
//             CustomDropdown<String>(
//               label: 'Drinking Habit',
//               selectedValue: controller.partnerDrinkingHabit,
//               items: const ['Any', 'Yes', 'No'],
//               itemToString: (val) => val,
//             ),
//             const SizedBox(height: 16),
//             CustomTextField(
//               label: 'Lifestyle Habits',
//               controller: controller.partnerLifestyleHabitsController,
//               maxLines: 2,
//               hint: 'Any specific lifestyle preferences',
//             ),
//             const SizedBox(height: 24),
//             // 6. Expectations Section
//             _buildSectionHeader('6. Expectations'),
//             const SizedBox(height: 16),
//             CustomTextField(
//               label: 'Other Expectations',
//               controller: controller.partnerOtherExpectationsController,
//               maxLines: 3,
//               hint: 'Describe any other specific expectations from your partner...',
//             ),
//             const SizedBox(height: 32),
//             Row(
//               children: [
//                 Expanded(
//                   child: OutlinedButton(
//                     onPressed: () => Get.back(),
//                     child: const Text('BACK'),
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//                 Expanded(
//                   child: ElevatedButton(
//                     onPressed: () {
//                       if (controller.validatePartnerPreferences()) {
//                         Get.to(() => UploadPhotoScreen());
//                         _showCompletionDialog(context);
//                       } else {
//                         Get.snackbar(
//                           'Validation Error',
//                           'Please fill all required fields: Have Children, Physical Status, Dosham, Eating Habit',
//                           snackPosition: SnackPosition.BOTTOM,
//                           backgroundColor: Colors.red,
//                           colorText: Colors.white,
//                           duration: const Duration(seconds: 5),
//                         );
//                       }
//                     },
//                     child: const Text('SUBMIT'),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildSectionHeader(String title) {
//     return Text(
//       title,
//       style: const TextStyle(
//         fontSize: 18,
//         fontWeight: FontWeight.w600,
//         color: Color(0xFF4CAF50),
//       ),
//     );
//   }

//   Widget _buildMultiSelectField(String label, List<String> options, RxList<String> selectedValues) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.w500,
//             color: Colors.grey[700],
//           ),
//         ),
//         const SizedBox(height: 8),
//         Wrap(
//           spacing: 8,
//           runSpacing: 8,
//           children: options.map((option) {
//             final isSelected = selectedValues.contains(option);
//             return FilterChip(
//               label: Text(option),
//               selected: isSelected,
//               onSelected: (selected) {
//                 if (selected) {
//                   selectedValues.add(option);
//                 } else {
//                   selectedValues.remove(option);
//                 }
//               },
//               selectedColor: const Color(0xFF4CAF50).withOpacity(0.2),
//               checkmarkColor: const Color(0xFF4CAF50),
//               backgroundColor: Colors.grey[100],
//               side: BorderSide(
//                 color: isSelected ? const Color(0xFF4CAF50) : Colors.grey[300]!,
//               ),
//             );
//           }).toList(),
//         ),
//       ],
//     );
//   }

//   void _showCompletionDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: Row(
//             children: [
//               Icon(Icons.check_circle, color: Colors.green[600], size: 28),
//               const SizedBox(width: 8),
//               const Text('Registration Complete!'),
//             ],
//           ),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 'Congratulations! Your matrimonial profile has been successfully created with all preferences.',
//                 style: TextStyle(fontSize: 16),
//               ),
//               const SizedBox(height: 16),
//               Container(
//                 padding: const EdgeInsets.all(12),
//                 decoration: BoxDecoration(
//                   color: Colors.green[50],
//                   borderRadius: BorderRadius.circular(8),
//                   border: Border.all(color: Colors.green[200]!),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'What\'s Next?',
//                       style: TextStyle(
//                         fontWeight: FontWeight.w600,
//                         color: Colors.green[700],
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     Text(
//                       '• Browse and connect with matches\n'
//                       '• Complete verification for better visibility\n'
//                       '• Update your preferences anytime\n'
//                       '• Start your journey to find your perfect partner',
//                       style: TextStyle(
//                         color: Colors.green[700],
//                         fontSize: 14,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           actions: [
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.of(context).pop();
//                 Get.snackbar(
//                   'Welcome!',
//                   'Your profile is now live. Start exploring matches!',
//                   snackPosition: SnackPosition.BOTTOM,
//                   backgroundColor: Colors.green,
//                   colorText: Colors.white,
//                   duration: const Duration(seconds: 3),
//                 );
//                 // Navigate to main app or dashboard
//               },
//               child: const Text('Start Exploring'),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }