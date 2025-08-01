import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/aboutus_controller.dart';
import 'package:matri_station/ui/aboutus/aboutus_content.dart';
import 'package:matri_station/widget/custom_app_bar_other_page.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  static const Color primaryColor = Color(0xFFE91E63);
  static const Color accentColor = Color(0xFF4CAF50);
  static const Color textColor = Color(0xFF2E2E2E);
  static const Color secondaryColor = Color(0xFFFF4081);

  @override
  Widget build(BuildContext context) {
    final AboutUsController controller = Get.put(AboutUsController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBarWidget(
        title: 'About Us',
        showBackButton: true,
      ),
      body: AboutUsContent(
        primaryColor: primaryColor,
        accentColor: accentColor,
        textColor: textColor,
        secondaryColor: secondaryColor,
        controller: controller,
      ),
    );
  }
}
