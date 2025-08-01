import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/accountsetting_controller.dart';
import 'package:matri_station/ui/accountsetting/accountsetting.dart';
import 'package:matri_station/ui/callpreference/callpreference_screen.dart';
import 'package:matri_station/ui/changepassword/changepassword_screen.dart';
import 'package:matri_station/ui/deactivatehide/deactivatehide_screen.dart';
import 'package:matri_station/ui/deleteaccount/deleteaccount_screen.dart';
import 'package:matri_station/ui/ignoredprofile/ignoredprofile_screen.dart';
import 'package:matri_station/ui/profile/blocked_user.dart';
import 'package:matri_station/widget/custom_app_bar_other_page.dart';

class AccountSettingsScreen extends StatelessWidget {
  final AccountSettingsController controller =
      Get.put(AccountSettingsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBarWidget(
        title: 'Account Settings',
        showBackButton: true,
      ),
      body: ListView(
        children: [
          AccountSettingsWidget(
            title: 'Blocked Profile',
            icon: Icons.person,
            onTap: () => Get.to(() => const BlockedUserScreen()),
          ),
          const Divider(height: 1, color: Color.fromARGB(255, 224, 221, 221)),
          AccountSettingsWidget(
            title: 'Ignored Profile',
            icon: Icons.lock,
            onTap: () => Get.to(() => const IgnoredProfileScreen()),
          ),
          const Divider(height: 1, color: Color.fromARGB(255, 224, 221, 221)),
          AccountSettingsWidget(
            title: 'Call preference',
            icon: Icons.phone,
            onTap: () => Get.to(() => const CallPreferenceScreen()),
          ),
          const Divider(height: 1, color: Color.fromARGB(255, 224, 221, 221)),
          AccountSettingsWidget(
            title: 'Changed Password',
            icon: Icons.security,
            onTap: () => Get.to(() => const ChangePasswordScreen()),
          ),
          const Divider(height: 1, color: Color.fromARGB(255, 224, 221, 221)),
          AccountSettingsWidget(
            title: 'Deactivate/Hide account',
            icon: Icons.language,
            onTap: () => Get.to(() => const DeactivateHideScreen()),
          ),
          const Divider(height: 1, color: Color.fromARGB(255, 224, 221, 221)),
          AccountSettingsWidget(
            title: 'Delete account',
            icon: Icons.help,
            onTap: () => Get.to(() => const DeleteAccountScreen()),
          ),
          const Divider(height: 1, color: Color.fromARGB(255, 224, 221, 221)),
        ],
      ),
    );
  }
}
