import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/privacysetting_controller.dart';
import 'package:matri_station/ui/privacysetting/privacysetting_content.dart';
import 'package:matri_station/widget/custom_app_bar_other_page.dart';

class PrivacySettingScreen extends StatelessWidget {
  const PrivacySettingScreen({super.key});

  // Color scheme (matching other screens)
  final Color primaryColor = const Color(0xFFE91E63);
  final Color accentColor = const Color(0xFF4CAF50);
  final Color backgroundColor = const Color(0xFFF8F1F1);
  final Color textColor = const Color(0xFF2E2E2E);
  final Color secondaryColor = const Color(0xFFF06292);

  @override
  Widget build(BuildContext context) {
    final PrivacySettingController controller =
        Get.put(PrivacySettingController());
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: const CustomAppBarWidget(
        title: 'Privacy Settings',
        showBackButton: true,
      ),
      body: PrivacySettingContent(
        primaryColor: accentColor,
        accentColor: accentColor,
        textColor: textColor,
        secondaryColor: secondaryColor,
        controller: controller,
      ),
    );
  }
}
