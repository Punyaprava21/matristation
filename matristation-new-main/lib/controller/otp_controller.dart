import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/services/token_helper.dart';
import 'package:matri_station/ui/formfillup/basic_details_screen.dart';
import 'dart:async';

import '../services/authServices/register_login_services.dart';

class OtpController extends GetxController {
  // Loading states
  var isLoading = false.obs;
  var isResending = false.obs;
  var isVerifying = false.obs;

  // OTP data
  var otpCode = ''.obs;
  var email = ''.obs;

  // Timer for resend functionality
  var resendTimer = 360.obs;
  Timer? _timer;

  // OTP input controllers
  final List<TextEditingController> otpControllers = List.generate(6, (index) => TextEditingController());
  final List<FocusNode> focusNodes = List.generate(6, (index) => FocusNode());

  void updateOtpCodeFromControllers() {
    otpCode.value = otpControllers.map((controller) => controller.text.trim()).join();
  }

  // Form validation
  var isOtpComplete = false.obs;
  var otpError = ''.obs;

  @override
  void onInit() {
    super.onInit();

    // Get email from arguments
    final args = Get.arguments as Map<String, dynamic>?;
    if (args != null) {
      email.value = args['email'] ?? '';
    }

    // Start resend timer
    startResendTimer();

    // Add listeners to OTP controllers
    for (int i = 0; i < otpControllers.length; i++) {
      otpControllers[i].addListener(() => onOtpChanged(i));
    }
  }

  @override
  void onClose() {
    _timer?.cancel();
    for (var controller in otpControllers) {
      controller.dispose();
    }
    for (var node in focusNodes) {
      node.dispose();
    }
    super.onClose();
  }

  void onOtpChanged(int index) {
    String value = otpControllers[index].text;

    // Move to next field if current field has value
    if (value.isNotEmpty && index < 5) {
      focusNodes[index + 1].requestFocus();
    }

    // Move to previous field if current field is empty and backspace is pressed
    if (value.isEmpty && index > 0) {
      focusNodes[index - 1].requestFocus();
    }

    // Update OTP code
    updateOtpCode();

    // Clear error when user starts typing
    if (otpError.value.isNotEmpty) {
      otpError.value = '';
    }
  }

  void updateOtpCode() {
    String code = '';
    for (var controller in otpControllers) {
      code += controller.text;
    }
    otpCode.value = code;
    isOtpComplete.value = code.length == 6;
  }

  void onOtpFieldTap(int index) {
    // Focus on the first empty field or the tapped field
    for (int i = 0; i < otpControllers.length; i++) {
      if (otpControllers[i].text.isEmpty) {
        focusNodes[i].requestFocus();
        return;
      }
    }
    focusNodes[index].requestFocus();
  }

  void clearOtp() {
    for (var controller in otpControllers) {
      controller.clear();
    }
    otpCode.value = '';
    isOtpComplete.value = false;
    otpError.value = '';
    focusNodes[0].requestFocus();
  }

  void startResendTimer() {
    resendTimer.value = 360; // 60 seconds (1 minute)
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (resendTimer.value > 0) {
        resendTimer.value--;
      } else {
        timer.cancel();
      }
    });
  }

  Future<void> resendOtp() async {
    if (resendTimer.value > 0 || email.value.isEmpty) return;

    isResending.value = true;
    otpError.value = '';

    try {
      final response = await ApiServices.resendOtp(email.value);

      if (response['success']) {
        startResendTimer();
        clearOtp();

        Get.snackbar(
          'Success',
          response['message'],
          snackPosition: SnackPosition.TOP,
          backgroundColor: Color(0xFF4CAF50),
          colorText: Colors.white,
          icon: Icon(Icons.check_circle, color: Colors.white),
          duration: Duration(seconds: 3),
          margin: EdgeInsets.all(16),
          borderRadius: 12,
        );
      } else {
        Get.snackbar(
          'Error',
          response['message'],
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red,
          colorText: Colors.white,
          icon: Icon(Icons.error, color: Colors.white),
          duration: Duration(seconds: 3),
          margin: EdgeInsets.all(16),
          borderRadius: 12,
        );
      }

    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to resend OTP. Please try again.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        icon: Icon(Icons.error, color: Colors.white),
        duration: Duration(seconds: 3),
        margin: EdgeInsets.all(16),
        borderRadius: 12,
      );
    } finally {
      isResending.value = false;
    }
  }

  Future<void> verifyOtp(String userEmail) async {
    if (!isOtpComplete.value) {
      otpError.value = 'Please enter complete OTP';
      return;
    }

    isVerifying.value = true;
    otpError.value = '';
    updateOtpCodeFromControllers(); // ✅ collect entered OTP


    try {
      final response = await ApiServices.verifyOtp(userEmail, otpCode.value);

// Safely access token from both root or nested
      final token = response['token'] ?? response['data']?['token'];

      if (response['message'] == "Registration successful") {
        if (token != null) {
          await TokenHelper.saveToken(token);
          print('✅ Token saved: $token');
        } else {
          print('❌ Token is still null');
        }

        // Continue your navigation
        Get.snackbar('Success', response['message']);
        Future.delayed(Duration(seconds: 1), () {
          Get.to(() => BasicDetailsScreen());
        });
      } else {
        otpError.value = response['message'];
        _shakeOtpFields();
      }


    } catch (e) {
      otpError.value = 'Verification failed. Please try again.';
      _shakeOtpFields();
    } finally {
      isVerifying.value = false;
    }
  }

  void _shakeOtpFields() {
    // Clear OTP fields for re-entry
    clearOtp();
  }

  String get maskedEmail {
    if (email.value.isEmpty || !email.value.contains('@')) return email.value;

    List<String> parts = email.value.split('@');
    String username = parts[0];
    String domain = parts[1];

    if (username.length <= 2) return email.value;
    return '${username.substring(0, 2)}****@$domain';
  }

  void goBack() {
    Get.back();
  }
}
