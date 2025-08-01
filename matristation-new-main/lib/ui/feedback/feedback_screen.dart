import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/feedback_controller.dart';
import 'package:matri_station/ui/feedback/feedback_content.dart';
import 'package:matri_station/widget/custom_app_bar_other_page.dart';

class FeedbackScreen extends StatelessWidget {
  const FeedbackScreen({super.key});

  static const Color primaryColor = Color(0xFFE91E63);
  static const Color accentColor = Color(0xFF4CAF50);

  static const Color textColor = Color(0xFF2E2E2E);
  static const Color secondaryColor = Color(0xFFFF4081);

  @override
  Widget build(BuildContext context) {
    final FeedbackController controller = Get.put(FeedbackController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBarWidget(
        title: 'Feedback',
        showBackButton: true,
      ),
      body: FeedbackContent(
        primaryColor: primaryColor,
        accentColor: accentColor,
        textColor: textColor,
        secondaryColor: secondaryColor,
        controller: controller,
      ),
    );
  }
}
