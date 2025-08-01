import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/deactivatehide_controller.dart';
import 'package:matri_station/widget/custom_app_bar_other_page.dart';
import 'package:matri_station/widget/custom_dropdown.dart';

class DeactivateHideScreen extends StatelessWidget {
  const DeactivateHideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final DeactivateHideController controller =
        Get.put(DeactivateHideController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBarWidget(title: 'Deactivate/Hide account'),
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
                  Icon(Icons.warning_amber_outlined, color: Colors.blue[700]),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Choose to hide or deactivate your account',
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
            const Text(
              'Account Action',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF4CAF50),
              ),
            ),
            const SizedBox(height: 16),
            Obx(() => Column(
                  children: controller.actionOptions.map((action) {
                    return RadioListTile<String>(
                      title: Text(
                        action,
                        style: TextStyle(
                          fontSize: 16,
                          color: controller.selectedAction.value == action
                              ? const Color(0xFF4CAF50)
                              : Colors.black,
                        ),
                      ),
                      value: action,
                      groupValue: controller.selectedAction.value,
                      onChanged: (value) {
                        controller.selectedAction.value = value!;
                        if (value == 'Deactivate') {
                          controller.hideDuration.value = '';
                        }
                      },
                      activeColor: const Color(0xFF4CAF50),
                    );
                  }).toList(),
                )),
            Obx(() => controller.selectedAction.value == 'Hide'
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      Text(
                        'Hide Duration *',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey[700],
                        ),
                      ),
                      const SizedBox(height: 8),
                      CustomDropdown<String>(
                        label: 'Select Duration',
                        selectedValue: controller.hideDuration,
                        items: controller.hideDurationOptions,
                        itemToString: (val) => val,
                      ),
                    ],
                  )
                : const SizedBox.shrink()),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Get.back(),
                    child: const Text('BACK',style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.w500),),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF4CAF50)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: controller.confirmAction,
                    child: const Text('CONFIRM',style: TextStyle(color: Colors.white,fontWeight: FontWeight.w500,fontSize: 16),),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4CAF50),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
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
