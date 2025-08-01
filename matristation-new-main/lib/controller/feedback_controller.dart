import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FeedbackController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final feedbackController = TextEditingController();
  final rating = 0.obs;

  var accentColor;

  @override
  void onInit() {
    super.onInit();

    nameController.text = '';
    emailController.text = '';
  }

  void setRating(int value) {
    rating.value = value;
  }

  void submitFeedback() {
    print('Feedback submitted: '
        'Name: ${nameController.text}, '
        'Email: ${emailController.text}, '
        'Rating: ${rating.value}, '
        'Feedback: ${feedbackController.text}');

    // Clear form after submission
    nameController.clear();
    emailController.clear();
    feedbackController.clear();
    rating.value = 0;

    Get.snackbar(
      'Thank You!',
      'Your feedback has been submitted successfully.',
      backgroundColor: Get.find<FeedbackController>().accentColor,
      colorText: Colors.white,
      snackPosition: SnackPosition.TOP,
    );
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    feedbackController.dispose();
    super.onClose();
  }
}
