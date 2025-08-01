import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/helpcenter_controller.dart';
import 'package:matri_station/ui/helpcenter/helpcenter_content.dart';
import 'package:matri_station/widget/custom_app_bar_other_page.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

 
  static const Color primaryColor = Color(0xFFE91E63); 
  static const Color accentColor = Color(0xFF4CAF50); 
  static const Color backgroundColor = Color(0xFFF8F1F1); // Light pinkish background
  static const Color textColor = Color(0xFF2E2E2E); // Dark text for contrast
  static const Color secondaryColor = Color(0xFFFF4081); // Vibrant pink for accents

  @override
  Widget build(BuildContext context) {
    final HelpCenterController controller = Get.put(HelpCenterController());

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: const CustomAppBarWidget(
        title: '24/7 Help Center',
        showBackButton: true, 
       
      ),
      body: HelpCenterContent(
        primaryColor: primaryColor,
        accentColor: accentColor,
        textColor: textColor,
        secondaryColor: secondaryColor,
        controller: controller,
      ),
    );
  }
}