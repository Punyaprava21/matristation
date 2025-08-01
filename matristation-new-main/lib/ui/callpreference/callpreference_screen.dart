import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/callpreference_controller.dart';
import 'package:matri_station/widget/custom_app_bar_other_page.dart';
import 'package:matri_station/widget/custom_dropdown.dart';

class CallPreferenceScreen extends StatelessWidget {
  const CallPreferenceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CallPreferenceController controller = Get.put(CallPreferenceController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBarWidget(title: 'Call Preference'),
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
                      'Set your call preferences for better communication',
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
            Text(
              'Call Preferences',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF4CAF50),
              ),
            ),
            const SizedBox(height: 16),
            CustomDropdown<String>(
              label: 'Preferred Call Time *',
              selectedValue: controller.preferredCallTime,
              items: controller.callTimeOptions,
              itemToString: (val) => val,
            ),
            const SizedBox(height: 16),
            Obx(() => CheckboxListTile(
                  title: const Text(
                    'Available for Calls',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey,
                    ),
                  ),
                  value: controller.isAvailableForCalls.value,
                  onChanged: (value) {
                    controller.isAvailableForCalls.value = value ?? false;
                  },
                  activeColor: const Color(0xFF4CAF50),
                  contentPadding: EdgeInsets.zero,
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
                    onPressed: controller.savePreferences,
                    child:  Text('SAVE',style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.w500),),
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