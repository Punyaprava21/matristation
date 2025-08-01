import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/ui/aboutus/aboutus_screen.dart';
import 'package:matri_station/ui/accountsetting/accountsetting_screen.dart';
import 'package:matri_station/ui/alerts%20and%20update/alertsupdate_screen.dart';
import 'package:matri_station/ui/chat/chat_screen.dart';
import 'package:matri_station/ui/communicationsetting/communicationsetting_screen.dart';
import 'package:matri_station/ui/contacthistory/contacthistory_screen.dart';
import 'package:matri_station/ui/editpartnerprefernce/editpartnerprefernce_screen.dart';
import 'package:matri_station/ui/editprofile/editprofile_screen.dart';
import 'package:matri_station/ui/feedback/feedback_screen.dart';
import 'package:matri_station/ui/helpcenter/helpcenter_screen.dart';
import 'package:matri_station/ui/helpsupport/helpsupport_screen.dart';
import 'package:matri_station/ui/notifications/notifications_screen.dart';
import 'package:matri_station/ui/privacypolicy/privacypolicy_screen.dart';
import 'package:matri_station/ui/privacysetting/privacysetting_screen.dart';
import 'package:matri_station/ui/profile/blocked_user.dart';
import 'package:matri_station/ui/profile/my_profile_screen.dart';
import 'package:matri_station/ui/referearn/referearn_screen.dart';
import 'package:matri_station/ui/refundpolicy/refundpolicy_screen.dart';
import 'package:matri_station/ui/share/share_screen.dart';
import 'package:matri_station/ui/smshistory/smshistory_screen.dart';
import 'package:matri_station/ui/termscondition/termscondition_screen.dart';
import 'package:matri_station/ui/upgradenow/upgradenow_screen.dart';
import 'package:matri_station/ui/wallet/wallet_screen.dart';

class ProfileController extends GetxController {
  var isLoading = false.obs;
  var userProfile = UserProfile().obs;
  var viewCount = 0.obs;
  var interestCount = 0.obs;
  var messageCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserProfile();
  }

  void loadUserProfile() {
    isLoading.value = true;

    // Simulate API call
    Future.delayed(const Duration(seconds: 1), () {
      userProfile.value = UserProfile(
        id: 'MAT123456',
        name: 'Priya Sharma',
        age: 26,
        location: 'Mumbai, Maharashtra',
        profileImage: '/placeholder.svg?height=120&width=120&text=Priya',
        isPremium: true,
      );

      viewCount.value = 245;
      interestCount.value = 18;
      messageCount.value = 12;

      isLoading.value = false;
    });
  }

  void editProfile() {
    Get.snackbar(
      'Edit Profile',
      'Redirecting to edit profile screen...',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF4CAF50),
      colorText: Colors.white,
    );
  }

  void editProfileImage() {
    Get.snackbar(
      'Change Photo',
      'Photo picker will open here...',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF4CAF50),
      colorText: Colors.white,
    );
  }

  void upgradePlan() {
    Get.snackbar(
      'Upgrade Plan',
      'Redirecting to upgrade plan screen...',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF4CAF50),
      colorText: Colors.white,
    );
  }

  void changePassword() {
    Get.snackbar(
      'Change Password',
      'Redirecting to change password screen...',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Color(0xFF4CAF50),
      colorText: Colors.white,
    );
  }

  void onMenuTap(String key) {
    switch (key) {
      case 'my_profile':
        Get.to(() => MyProfileScreen());
        break;
      case 'blocked_users':
        Get.to(() => const BlockedUserScreen());
        break;
      case 'notifications':
        Get.to(() => const AppNotificationsScreen());
        break;
      case 'wallet':
        Get.to(() => const WalletScreen());
        break;
      case 'refer_earn':
        Get.to(() => const ReferEarnScreen());
        break;
      case 'privacy_policy':
        Get.to(() => const PrivacyPolicyScreen());
        break;
      case 'terms_conditions':
        Get.to(() => const TermsConditionsScreen());
        break;
      case 'refund_policy':
        Get.to(() => const RefundPolicyScreen());
        break;
      case 'share_app':
        Get.to(() => const ShareScreen());
        break;
      case 'chat':
        Get.to(() => ChatScreen());
        break;
      case 'edit_profile':
        Get.to(() => const EditScreen());
        break;
      case 'edit_partner_prefernce':
        Get.to(() => const EditPartnerPreferenceScreen());
        break;
      case 'privacy_setting':
       Get.to(() => const PrivacySettingScreen());
        break;
      case 'communication_setting':
       Get.to(() => const CommunicationsettingScreen());
        break;
      case 'account_setting':
       Get.to(() =>  AccountSettingsScreen());
        break;
      case 'contact_history':
        Get.to(() => const ContactHistoryScreen());
        break;
      case 'sms_history':
       Get.to(() => const SmsHistoryScreen());
        break;
      case 'upgrade_now':
       Get.to(() => const UpgradeNowScreen());
        break;
      case 'feedback':
      Get.to(() => const FeedbackScreen());
        break;
      case 'help & support':
         Get.to(() => const HelpsupportScreen());
        break;
      case 'about_us':
       Get.to(() => const AboutUsScreen());
        break;
      case '24 * 7 Help Center':
       Get.to(() => const HelpCenterScreen());
        break;
      case 'alerts & updates':
        Get.to(() => const AlertsupdateScreen());
        break;
    }
  }
}

class UserProfile {
  final String id;
  final String name;
  final int age;
  final String location;
  final String profileImage;
  final bool isPremium;

  UserProfile({
    this.id = '',
    this.name = '',
    this.age = 0,
    this.location = '',
    this.profileImage = '',
    this.isPremium = false,
  });
}
