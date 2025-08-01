// lib/views/terms_conditions_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:matri_station/controller/termscondition_controller.dart';
import 'package:matri_station/ui/termscondition/termsection.dart';
import 'package:matri_station/widget/custom_app_bar_other_page.dart';


class TermsConditionsScreen extends StatelessWidget {
  const TermsConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize the controller
    final TermsConditionsController controller = Get.put(TermsConditionsController());

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: CustomAppBarWidget(title: 'Terms and Conditions',),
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
                children: controller.termsSections
                    .map((section) => TermsSection(section: section))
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