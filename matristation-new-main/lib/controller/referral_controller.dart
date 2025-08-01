// lib/controllers/referral_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:matri_station/models/referral_model.dart';
import 'package:share_plus/share_plus.dart';


class ReferralController extends GetxController {
  
  final referral = ReferralModel(referralCode: 'MATRI2025').obs;

  
  void copyReferralCode() {
    Clipboard.setData(ClipboardData(text: referral.value.referralCode));
    Get.snackbar(
      'Copied!',
      'Referral code copied to clipboard',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF4CAF50),
      colorText: Colors.white,
    );
  }

  
  void shareReferralCode() {
    Share.share(
      'Check out this app and use my referral code: ${referral.value.referralCode}',
      subject: 'Join Matristation with my referral code!',
    );
  }

  // Example: Method to fetch referral code from an API
  // Future<void> fetchReferralCode() async {
  //   try {
  //     final response = await http.get(Uri.parse('https://api.example.com/referral'));
  //     if (response.statusCode == 200) {
  //       final data = jsonDecode(response.body);
  //       referral.value = ReferralModel.fromJson(data);
  //     } else {
  //       Get.snackbar('Error', 'Failed to load referral code');
  //     }
  //   } catch (e) {
  //     Get.snackbar('Error', 'Failed to load referral code: $e');
  //   }
  // }
}