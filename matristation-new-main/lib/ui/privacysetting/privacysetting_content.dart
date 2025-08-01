import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/privacysetting_controller.dart';

class PrivacySettingContent extends StatelessWidget {
  final Color primaryColor;
  final Color accentColor;
  final Color textColor;
  final Color secondaryColor;
  final PrivacySettingController controller;

  const PrivacySettingContent({
    super.key,
    required this.primaryColor,
    required this.accentColor,
    required this.textColor,
    required this.secondaryColor,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Text(
            'Manage Your Privacy',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: textColor,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Control how your profile and data are shared.',
            style: TextStyle(
              fontSize: 13,
              color: textColor.withOpacity(0.7),
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(height: 24),

          // Visibility Settings Card
          _buildSectionCard(
            context,
            title: 'Profile Visibility',
            children: [
              Obx(
                () => SwitchListTile(
                  title: Text(
                    'Profile Visible to All',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: textColor,
                    ),
                  ),
                  subtitle: Text(
                    'Allow all users to see your profile',
                    style: TextStyle(
                      fontSize: 12,
                      color: textColor.withOpacity(0.6),
                    ),
                  ),
                  value: controller.profileVisibleToAll.value,
                  onChanged: controller.toggleProfileVisibility,
                  activeColor: accentColor,
                  secondary:
                      Icon(Icons.visibility, color: secondaryColor, size: 24),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
              ),
              Obx(
                () => SwitchListTile(
                  title: Text(
                    'Photos Visible to Verified Users Only',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: textColor,
                    ),
                  ),
                  subtitle: Text(
                    'Restrict photos to verified users',
                    style: TextStyle(
                      fontSize: 12,
                      color: textColor.withOpacity(0.6),
                    ),
                  ),
                  value: controller.photosVisibleToVerified.value,
                  onChanged: controller.togglePhotoVisibility,
                  activeColor: accentColor,
                  secondary: Icon(Icons.photo, color: secondaryColor, size: 24),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Communication Settings Card
          _buildSectionCard(
            context,
            title: 'Communication Settings',
            children: [
              Obx(
                () => SwitchListTile(
                  title: Text(
                    'Allow Messages from All',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: textColor,
                    ),
                  ),
                  subtitle: Text(
                    'Receive messages from any user',
                    style: TextStyle(
                      fontSize: 12,
                      color: textColor.withOpacity(0.6),
                    ),
                  ),
                  value: controller.messagesFromAll.value,
                  onChanged: controller.toggleMessagePermission,
                  activeColor: accentColor,
                  secondary:
                      Icon(Icons.message, color: secondaryColor, size: 24),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),

          // Save Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                controller.saveSettings();
                Get.snackbar(
                  'Success',
                  'Privacy settings updated successfully!',
                  backgroundColor: accentColor,
                  colorText: Colors.white,
                  snackPosition: SnackPosition.TOP,
                  margin: const EdgeInsets.all(16),
                  borderRadius: 12,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: accentColor,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 2,
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              child: const Text(
                'Save Settings',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard(BuildContext context,
      {required String title, required List<Widget> children}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }
}
