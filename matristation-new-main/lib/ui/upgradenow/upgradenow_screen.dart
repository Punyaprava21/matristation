import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/upgradenow_controller.dart';
import 'package:matri_station/ui/upgradenow/upgradenow_content.dart';
import 'package:matri_station/widget/custom_app_bar_other_page.dart';

class UpgradeNowScreen extends StatelessWidget {
  const UpgradeNowScreen({super.key});

  // Color scheme (aligned with Matri Station, green buttons)
  static const Color primaryColor = Color(0xFFE91E63);
  static const Color accentColor = Color(0xFF4CAF50);

  static const Color textColor = Color(0xFF2E2E2E);
  static const Color secondaryColor = Color(0xFFFF4081);

  @override
  Widget build(BuildContext context) {
    final UpgradeNowController controller = Get.put(UpgradeNowController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBarWidget(
        title: 'Upgrade Now',
        showBackButton: true,
      ),
      body: UpgradeNowContent(
        primaryColor: primaryColor,
        accentColor: accentColor,
        textColor: textColor,
        secondaryColor: secondaryColor,
        controller: controller,
      ),
    );
  }
}
