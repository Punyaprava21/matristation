import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/notifications_controller.dart';
import 'package:matri_station/ui/notifications/notifications_item.dart';
import 'package:matri_station/widget/custom_app_bar_other_page.dart';

class AppNotificationsScreen extends StatelessWidget {
  const AppNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure the controller is initialized (can be done here or elsewhere)
    Get.put(AppNotificationsController());

    return const Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBarWidget(
        title: 'App Notifications',
      ),
      body: AppNotificationsWidget(),
    );
  }
}