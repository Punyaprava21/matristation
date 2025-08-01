// lib/controllers/terms_conditions_controller.dart
import 'package:get/get.dart';
import 'package:matri_station/models/terms_condition_model.dart';


class TermsConditionsController extends GetxController {
  // Observable list of terms sections
  final termsSections = <TermsSectionModel>[].obs;
  // Observable last updated date
  final lastUpdated = 'July 18, 2025'.obs;

  @override
  void onInit() {
    super.onInit();
    // Initialize with sample data (replace with API call if needed)
    loadTermsSections();
  }

  void loadTermsSections() {
    // Sample data (can be replaced with API call)
    termsSections.addAll([
      TermsSectionModel(
        title: '1. Introduction',
        content:
            'Welcome to Matristation! These Terms and Conditions ("Terms") govern your use of our mobile application (the "App") and any related services provided by Matristation ("we," "us," or "our"). By accessing or using the App, you agree to be bound by these Terms. If you do not agree with any part of these Terms, you must not use the App.',
      ),
      TermsSectionModel(
        title: '2. Use of the App',
        content:
            'You agree to use the App only for lawful purposes and in a manner that does not infringe the rights of, restrict, or inhibit anyone else\'s use and enjoyment of the App. Prohibited behavior includes:\n\n'
            '• Engaging in any unlawful or fraudulent activity\n'
            '• Uploading or transmitting viruses or any other malicious code\n'
            '• Attempting to gain unauthorized access to our systems or networks\n'
            '• Harassing or causing distress to any other user',
      ),
      TermsSectionModel(
        title: '3. Account Responsibilities',
        content:
            'To use certain features of the App, you may need to create an account. You are responsible for:\n\n'
            '• Maintaining the confidentiality of your account credentials\n'
            '• All activities that occur under your account\n'
            '• Notifying us immediately of any unauthorized use of your account\n\n'
            'We reserve the right to suspend or terminate your account if any information provided is inaccurate or violates these Terms.',
      ),
      TermsSectionModel(
        title: '4. Intellectual Property',
        content:
            'The App and its content, including but not limited to text, images, logos, and software, are owned by Matristation or its licensors and are protected by copyright, trademark, and other intellectual property laws. You may not copy, modify, distribute, or reproduce any content from the App without our prior written consent.',
      ),
      TermsSectionModel(
        title: '5. Limitation of Liability',
        content:
            'To the fullest extent permitted by law, Matristation shall not be liable for any indirect, incidental, special, consequential, or punitive damages, or any loss of profits or revenues, whether incurred directly or indirectly, or any loss of data, use, goodwill, or other intangible losses resulting from your use of the App.',
      ),
      TermsSectionModel(
        title: '6. Termination',
        content:
            'We may terminate or suspend your access to the App at any time, with or without cause, and with or without notice, if we believe you have violated these Terms. Upon termination, your right to use the App will cease immediately.',
      ),
      TermsSectionModel(
        title: '7. Changes to These Terms',
        content:
            'We may update these Terms from time to time. We will notify you of any changes by posting the new Terms on this page. You are advised to review these Terms periodically for any changes. Changes are effective when posted.',
      ),
      TermsSectionModel(
        title: '8. Contact Us',
        content:
            'If you have any questions about these Terms and Conditions, please contact us:\n\n'
            '• By email: support@matristation.com\n'
            '• By visiting this page on our website: www.matristation.com/contact',
      ),
    ]);
  }

  // Example: Method to fetch terms and conditions from an API
  // Future<void> fetchTermsSections() async {
  //   try {
  //     final response = await http.get(Uri.parse('https://api.example.com/terms-conditions'));
  //     if (response.statusCode == 200) {
  //       final List<dynamic> data = jsonDecode(response.body);
  //       termsSections.assignAll(data.map((json) => TermsSectionModel.fromJson(json)).toList());
  //     } else {
  //       Get.snackbar('Error', 'Failed to load terms and conditions');
  //     }
  //   } catch (e) {
  //     Get.snackbar('Error', 'Failed to load terms and conditions: $e');
  //   }
  // }
}