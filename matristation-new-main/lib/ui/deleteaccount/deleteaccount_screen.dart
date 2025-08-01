import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/deleteaccount_controller.dart';
import 'package:matri_station/widget/custom_app_bar_other_page.dart';
import 'package:matri_station/widget/custom_dropdown.dart';

class DeleteAccountScreen extends StatelessWidget {
  const DeleteAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final DeleteAccountController controller =
        Get.put(DeleteAccountController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBarWidget(title: 'Delete Account'),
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
                  Icon(Icons.delete_outline, color: Colors.blue[700]),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'This will permanently delete your account and data',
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
              'Deletion Details',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF4CAF50),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Please select a reason for deleting your account',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 16),
            Obx(() {
              // Access controller.deletionReason.value to establish dependency
              final currentReason = controller.deletionReason.value;
              return CustomDropdown<String>(
                label: 'Reason for Deletion *',
                selectedValue: controller.deletionReason,
                items: controller.reasonOptions,
                itemToString: (val) => val,
              );
            }),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Get.back(),
                    child: const Text('BACK',style: TextStyle(color: Colors.white,fontWeight: FontWeight.w500,fontSize: 16) ,),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.grey,
                      side: const BorderSide(color: Colors.white),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: controller.confirmDeletion,
                    child: const Text('CONFIRM' ,style: TextStyle(color: Colors.white,fontWeight: FontWeight.w500,fontSize: 16),),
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
