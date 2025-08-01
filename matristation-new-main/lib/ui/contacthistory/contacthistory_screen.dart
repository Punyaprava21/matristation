import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/contacthistory_controller.dart';
import 'package:matri_station/ui/contacthistory/contacthistory_content.dart';
import 'package:matri_station/widget/custom_app_bar_other_page.dart';

class ContactHistoryScreen extends StatelessWidget {
  const ContactHistoryScreen({super.key});

  // Color scheme (aligned with Matri Station, distinct yet cohesive)
  static const Color primaryColor = Color(0xFFE91E63); 
  static const Color accentColor =
        Color(0xFF4CAF50); 

  static const Color textColor = Color(0xFF2E2E2E);
  static const Color secondaryColor =
      Color(0xFFD81B60); 

  @override
  Widget build(BuildContext context) {
    final ContactHistoryController controller =
        Get.put(ContactHistoryController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBarWidget(
        title: 'Contact History',
        showBackButton: true, 
      ),
      body: ContactHistoryContent(
        primaryColor: primaryColor,
        accentColor:  const Color(0xFF4CAF50),
        textColor: textColor,
        secondaryColor: secondaryColor,
        controller: controller,
      ),
    );
  }
}
