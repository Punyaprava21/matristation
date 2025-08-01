import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/ui/dashboard_screen.dart';
import '../services/authServices/register_login_services.dart';
import '../services/token_helper.dart';

class LoginController extends GetxController {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  var isLoading = false.obs;
  var isPasswordHidden = true.obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  Future<void> loginUser() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (!formKey.currentState!.validate()) return;

    if (email.isEmpty || password.isEmpty) {
      Get.snackbar("Error", "Please fill all fields");
      return;
    }

    final body = {
      "login": email,
      "password": password,
    };

    isLoading.value = true;
    final response = await ApiServices().login(body);
    isLoading.value = false;

    if (response['success']) {
      final token = response['token'];
      print("✅ Token: $token");

      await TokenHelper.saveToken(token);
      Get.snackbar("Success", "Login Successful");
      Get.to(() => DashboardScreen());

    } else {
      Get.snackbar("Login Failed", response['message'] ?? "Unknown error");
    }
  }
}
