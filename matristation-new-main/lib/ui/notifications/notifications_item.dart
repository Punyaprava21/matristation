import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/notifications_controller.dart';

class AppNotificationsWidget extends StatelessWidget {
  const AppNotificationsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final AppNotificationsController controller =
        Get.find<AppNotificationsController>();

    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        const Text(
          'Member Activity',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'if you turn these off, you won\'t be notified about the activity of other members on your profile.',
          style: TextStyle(
            fontSize: 14,
            color: Colors.black54,
          ),
        ),
        const SizedBox(height: 16),
        _buildNotificationSection(
          title: 'Request',
          description: 'Get notified when someone sends you a request.',
          isEnabled: controller.isRequestEnabled,
          onChanged: controller.toggleRequest,
        ),
        _buildNotificationSection(
          title: 'Shortlist',
          description: 'Be alerted when someone adds you to their shortlist.',
          isEnabled: controller.isShortlistEnabled,
          onChanged: controller.toggleShortlist,
        ),
        _buildNotificationSection(
          title: 'Profile Views',
          description: 'Know when someone views your profile.',
          isEnabled: controller.isProfileViewsEnabled,
          onChanged: controller.toggleProfileViews,
        ),
        _buildNotificationSection(
          title: 'Interest Acceptance',
          description: 'Receive updates on interest acceptance.',
          isEnabled: controller.isInterestAcceptanceEnabled,
          onChanged: controller.toggleInterestAcceptance,
        ),
        const SizedBox(height: 16),
        const Text(
          'More Alerts',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'if you turn these off, you will miss out on our recommendations based on your preferences.',
          style: TextStyle(
            fontSize: 14,
            color: Colors.black54,
          ),
        ),
        const SizedBox(height: 16),
        _buildNotificationSection(
          title: 'Recently Joined',
          description: 'Discover members who have recently joined.',
          isEnabled: controller.isRecentlyJoinedEnabled,
          onChanged: controller.toggleRecentlyJoined,
        ),
        _buildNotificationSection(
          title: 'Daily Matches',
          description: 'Daily matches based on your suggestions.',
          isEnabled: controller.isDailyMatchesEnabled,
          onChanged: controller.toggleDailyMatches,
        ),
      ],
    );
  }

  Widget _buildNotificationSection({
    required String title,
    required String description,
    required RxBool isEnabled,
    required Function(bool) onChanged,
  }) {
    return Card(
      color: Colors.white,
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: ListTile(
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        subtitle: Text(
          description,
          style: TextStyle(
            fontSize: 14,
            color: Colors.black54,
          ),
        ),
        trailing: Obx(
          () => Switch(
            value: isEnabled.value,
            onChanged: onChanged,
            activeColor: Colors.green,
            activeTrackColor: Colors.green[200],
            inactiveThumbColor: Colors.grey[400],
            inactiveTrackColor: Colors.grey[300],
          ),
        ),
      ),
    );
  }
}
