import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/authServices/register_login_services.dart';
import '../ui/otp_screen.dart';

class RegisterController extends GetxController {
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  var obscurePassword = true.obs;
  var obscureConfirmPassword = true.obs;
  var isLoading = false.obs;

  @override
  void onClose() {
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }

  Future<void> registerUser() async {
    final body = {
      "email": emailController.text.trim(),
      "phone": phoneController.text.trim(),
      "password": passwordController.text.trim(),
      "password_confirmation": confirmPasswordController.text.trim(), // Add this field if required by API
    };

    isLoading.value = true;

    final response = await ApiServices().registerUser(body);

    isLoading.value = false;

    if (response['message'] ==  "OTP sent to email") {
      // Navigate or show success
      Get.snackbar("Success", "OTP Sent to email");
      Get.to(() => OtpScreen(email: emailController.text.trim(),)); // optional navigation
    } else {
      print("❌💍💍 Error: ${response['message']}");
      Get.snackbar("Error", response['email'] ?? "Something went wrong");
    }
  }
}
