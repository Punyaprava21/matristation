// lib/views/refund_policy_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:matri_station/controller/refundpolicy_controller.dart';
import 'package:matri_station/ui/refundpolicy/refundsection.dart';
import 'package:matri_station/widget/custom_app_bar_other_page.dart';

class RefundPolicyScreen extends StatelessWidget {
  const RefundPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize the controller
    final RefundPolicyController controller = Get.put(RefundPolicyController());

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: CustomAppBarWidget(title: 'Refund Policy'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(
              () => Text(
                'Last Updated: ${controller.lastUpdated.value}',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: Colors.grey[600],
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Obx(
              () => Column(
                children: controller.refundSections
                    .map((section) => RefundSection(section: section))
                    .toList(),
              ),
            ),
            const SizedBox(height: 30),
            Center(
              child: Text(
                'Thank you for trusting Matristation.',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
