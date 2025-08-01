import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

class ShareScreenController extends GetxController {
  var shareMessageController = TextEditingController();

  @override
  void onClose() {
    shareMessageController.dispose();
    super.onClose();
  }

  void shareApp() {
    String message = shareMessageController.text.isNotEmpty
        ? shareMessageController.text
        : 'Check out Matri Station, the best app for finding your perfect match! Download now: https://matristation.com/app';

    print('Sharing app with message: $message');

    Share.share(
      message,
      subject: 'Invite to Matri Station',
    );

    Get.snackbar(
      'Success',
      'App shared successfully!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
    );
  }
}
