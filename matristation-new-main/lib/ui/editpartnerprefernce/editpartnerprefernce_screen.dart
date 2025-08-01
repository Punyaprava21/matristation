import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/editpartnerprefernce_controller.dart';
import 'package:matri_station/ui/editpartnerprefernce/editpartnerpreferncecontent.dart';
import 'package:matri_station/widget/custom_app_bar_other_page.dart';

class EditPartnerPreferenceScreen extends StatelessWidget {
  const EditPartnerPreferenceScreen({super.key});

  // Color scheme (matching other screens)
  final Color primaryColor = const Color(0xFFE91E63); // Vibrant Pink
  final Color accentColor = const Color(0xFF4CAF50); // Green
  final Color backgroundColor = const Color(0xFFF8F1F1); // Light Pinkish-White
  final Color textColor = const Color(0xFF2E2E2E); // Dark Gray
  final Color secondaryColor = const Color(0xFFF06292); // Softer Pink

  @override
  Widget build(BuildContext context) {
    final EditPartnerPreferenceController controller =
        Get.put(EditPartnerPreferenceController());
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: const CustomAppBarWidget(
        title: 'Edit Partner Preferences',
        showBackButton: true,
      ),
      body: EditPartnerPreferenceContent(
        primaryColor: primaryColor,
        accentColor: accentColor,
        textColor: textColor,
        secondaryColor: secondaryColor,
        controller: controller,
      ),
    );
  }
}
