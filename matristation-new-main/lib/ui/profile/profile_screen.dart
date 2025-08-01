import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/ui/profile/profile_header.dart';
import 'package:matri_station/widget/custom_app_bar_other_page.dart';
import '../../controller/profile_controller.dart';

class ProfileScreen extends StatelessWidget {
  final ProfileController controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: CustomAppBarWidget(
        title: 'Profile',
        showBackButton: false,
      ),
      body: Obx(() => controller.isLoading.value
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF4CAF50)))
          : SingleChildScrollView(
              child: Column(
                children: [
                  ProfileHeader(),
                  SizedBox(height: 8),
                  _buildMenuOptions(),
                  SizedBox(height: 20),
                ],
              ),
            )),
    );
  }

  Widget _buildMenuOptions() {
   final menuItems = [
  {
    'key': 'my_profile',
    'title': 'My Profile',
    'subtitle': 'View and manage your profile details',
    'icon': Icons.person_outline,
    'color': Color(0xFF4CAF50),
  },
  {
    'key': 'blocked_users',
    'title': 'Blocked Users',
    'subtitle': 'Manage blocked profiles',
    'icon': Icons.block,
    'color': Color(0xFFFF5722),
  },
  {
    'key': 'notifications',
    'title': 'Notifications',
    'subtitle': 'Manage your notification preferences',
    'icon': Icons.notifications_none,
    'color': Color(0xFF2196F3),
  },
  {
    'key': 'wallet',
    'title': 'Wallet',
    'subtitle': 'View balance and transaction history',
    'icon': Icons.account_balance_wallet_outlined,
    'color': Color(0xFF9C27B0),
  },
  {
    'key': 'refer_earn',
    'title': 'Refer & Earn',
    'subtitle': 'Invite friends and earn rewards',
    'icon': Icons.card_giftcard,
    'color': Color(0xFFFF9800),
  },
  {
    'key': 'privacy_policy',
    'title': 'Privacy Policy',
    'subtitle': 'Read our privacy policy',
    'icon': Icons.security,
    'color': Color(0xFF607D8B),
  },
  {
    'key': 'terms_conditions',
    'title': 'Terms and Conditions',
    'subtitle': 'Understand our terms of service',
    'icon': Icons.description_outlined,
    'color': Color(0xFF795548),
  },
  {
    'key': 'refund_policy',
    'title': 'Refund Policy',
    'subtitle': 'Learn about our refund policy',
    'icon': Icons.account_balance,
    'color': Color(0xFF009688),
  },
  {
    'key': 'share_app',
    'title': 'Share App',
    'subtitle': 'Share the app with friends',
    'icon': Icons.share,
    'color': Color(0xFF009688),
  },
  {
    'key': 'chat',
    'title': 'Chat',
    'subtitle': 'Connect with support or users',
    'icon': Icons.chat_bubble_outline,
    'color': Color(0xFF009688),
  },
  {
    'key': 'edit_profile',
    'title': 'Edit Profile',
    'subtitle': 'Update your personal information',
    'icon': Icons.edit,
    'color': Color(0xFF009688),
  },
  {
    'key': 'edit_partner_prefernce',
    'title': 'Edit Partner Preference', // Fixed typo: "Prefernce" to "Preference"
    'subtitle': 'Customize your partner preferences',
    'icon': Icons.favorite_border,
    'color': Color(0xFF009688),
  },
  {
    'key': 'privacy_setting',
    'title': 'Privacy Setting',
    'subtitle': 'Control your privacy settings',
    'icon': Icons.lock_outline,
    'color': Color(0xFF009688),
  },
  {
    'key': 'communication_setting',
    'title': 'Communication Setting',
    'subtitle': 'Manage communication preferences',
    'icon': Icons.mail_outline,
    'color': Color(0xFF009688),
  },
  {
    'key': 'account_setting',
    'title': 'Account Setting',
    'subtitle': 'Manage your account details',
    'icon': Icons.settings,
    'color': Color(0xFF009688),
  },
  {
    'key': 'contact_history',
    'title': 'Contact History',
    'subtitle': 'View your contact interactions',
    'icon': Icons.history,
    'color': Color(0xFF009688),
  },
  {
    'key': 'sms_history',
    'title': 'SMS History',
    'subtitle': 'Review your SMS interactions',
    'icon': Icons.sms,
    'color': Color(0xFF009688),
  },
  {
    'key': 'upgrade_now',
    'title': 'Upgrade Now',
    'subtitle': 'Unlock premium features',
    'icon': Icons.star_border,
    'color': Color(0xFF009688),
  },
  {
    'key': 'feedback',
    'title': 'Feedback',
    'subtitle': 'Share your feedback with us',
    'icon': Icons.feedback_outlined,
    'color': Color(0xFF009688),
  },
  {
    'key': 'help & support',
    'title': 'Help & Support',
    'subtitle': 'Get assistance and support',
    'icon': Icons.help_outline,
    'color': Color(0xFF009688),
  },
  {
    'key': 'about_us',
    'title': 'About Us',
    'subtitle': 'Learn more about our app',
    'icon': Icons.info_outline,
    'color': Color(0xFF009688),
  },
  {
    'key': '24 * 7 Help Center',
    'title': '24 * 7 Help Center',
    'subtitle': 'Access round-the-clock support',
    'icon': Icons.support_agent,
    'color': Color(0xFF009688),
  },
  {
    'key': 'alerts & updates',
    'title': 'Alerts & Updates',
    'subtitle': 'Stay updated with alerts',
    'icon': Icons.campaign,
    'color': Color(0xFF009688),
  },
];
    return Column(
      children: [
        ...menuItems.asMap().entries.map((entry) {
          int index = entry.key;
          Map<String, dynamic> item = entry.value;
          bool isLast = index == menuItems.length - 1;

          return _buildMenuItem(
            title: item['title'],
            icon: item['icon'],
            color: Colors.green,
            onTap: () => controller.onMenuTap(item['key']),
            showDivider: !isLast,
          );
        }).toList(),
      ],
    );
  }

  Widget _buildMenuItem({
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
    bool showDivider = true,
  }) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: color,
                    size: 20,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: Colors.grey[400],
                  size: 20,
                ),
              ],
            ),
          ),
        ),
        if (showDivider)
          Divider(
            height: 1,
            thickness: 0.5,
            indent: 68,
            endIndent: 20,
            color: Colors.grey[300],
          ),
      ],
    );
  }
}
