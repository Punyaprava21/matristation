import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/my_profile_controller.dart';
import 'package:matri_station/ui/login_screen.dart';

import 'controller/registration_controller.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialBinding: AppBinding(),
      home: LoginScreen(),
    );
  }
}

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => RegistrationController());
    Get.lazyPut(() => MyProfileController());

  }
}
