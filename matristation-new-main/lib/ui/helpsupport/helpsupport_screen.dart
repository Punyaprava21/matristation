import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/helpsupport_controller.dart';
import 'package:matri_station/ui/helpsupport/helpsupport.dart';
import 'package:matri_station/widget/custom_app_bar_other_page.dart';


class HelpsupportScreen extends StatelessWidget {
  const HelpsupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure the controller is initialized
    Get.put(HelpSupportController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBarWidget(
        title: 'Help & Support',
      ),
      body: HelpSupportWidget(),
    );
  }
}