import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/communicationsetting_controller.dart';
import 'package:matri_station/widget/custom_app_bar_other_page.dart';

class CommunicationsettingScreen extends StatelessWidget {
  const CommunicationsettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CommunicationSettingController controller =
        Get.put(CommunicationSettingController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBarWidget(
        title: 'Communication Settings',
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: const [
          Text(
            'This will help you to customize your Communication preferences',
            style: TextStyle(
              fontSize: 16,
              color: Colors.black87,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 20),
          Card(
            color: Colors.white,
            elevation: 2,
            margin: EdgeInsets.zero,
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'App Notifications',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      // Obx(() => Checkbox(
                      //       value: controller.isAppNotificationsEnabled.value,
                      //       onChanged: (value) => controller
                      //           .toggleAppNotifications(value ?? false),
                      //       //activeColor: Colors.green,
                      //     )),
                      Expanded(
                        child: Text(
                          'Get notified instantly about the matches and the messages',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black54,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          Card(
            color: Colors.white,
            elevation: 2,
            margin: EdgeInsets.zero,
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Email',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      // Obx(() => Checkbox(
                      //       value: controller.isEmailEnabled.value,
                      //       onChanged: (value) =>
                      //           controller.toggleEmail(value ?? false),
                      //       //activeColor: Colors.green,
                      //     )),
                      Expanded(
                        child: Text(
                          'The profile related information will be sent to your mailbox',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black54,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
