import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/smshistory_controller.dart';
import 'package:matri_station/ui/smshistory/smshistory_content.dart';
import 'package:matri_station/widget/custom_app_bar_other_page.dart';

class SmsHistoryScreen extends StatelessWidget {
  const SmsHistoryScreen({super.key});

  static const Color primaryColor = Color(0xFFE91E63);
  static const Color accentColor = Color(0xFF4CAF50);

  static const Color textColor = Color(0xFF2E2E2E);
  static const Color secondaryColor = Color(0xFFFF4081);

  @override
  Widget build(BuildContext context) {
    final SmsHistoryController controller = Get.put(SmsHistoryController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBarWidget(
        title: 'SMS History',
        showBackButton: true,
      ),
      body: SmsHistoryContent(
        primaryColor: primaryColor,
        accentColor: accentColor,
        textColor: textColor,
        secondaryColor: secondaryColor,
        controller: controller,
      ),
    );
  }
}
