import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/widget/custom_app_bar_other_page.dart';
import 'package:matri_station/widget/upload_photo_content.dart';

import '../../controller/upload_photo_controller.dart';

class UploadPhotoScreen extends StatelessWidget {
  // Color scheme
  final Color primaryColor = const Color(0xFFE91E63); // Vibrant Pink
  final Color accentColor = const Color(0xFF4CAF50); // Green
  final Color backgroundColor = Colors.white; // White as per provided code
  final Color textColor = const Color(0xFF2E2E2E); // Dark Gray
  final Color secondaryColor = const Color(0xFFF06292); // Softer Pink
  final UploadPhotoController controller = Get.put(UploadPhotoController());

  UploadPhotoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: const CustomAppBarWidget(
        title: 'Upload Photo',
        showBackButton: false,
      ),
      body: UploadPhotoContent(
        primaryColor: primaryColor,
        accentColor: accentColor,
        textColor: textColor,
        secondaryColor: secondaryColor,
        controller: controller,
      ),
    );
  }
}