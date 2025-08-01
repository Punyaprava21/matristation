// lib/controllers/privacy_policy_controller.dart
import 'package:get/get.dart';
import 'package:matri_station/models/privacypolicy_model.dart';


class PrivacyPolicyController extends GetxController {
  // Observable list of policy sections
  final policySections = <PolicySectionModel>[].obs;
  // Observable last updated date
  final lastUpdated = 'July 18, 2025'.obs;

  @override
  void onInit() {
    super.onInit();
  
    loadPolicySections();
  }

  void loadPolicySections() {
    // Sample data (can be replaced with API call)
    policySections.addAll([
      PolicySectionModel(
        title: '1. Introduction',
        content:
            'Welcome to Matristation! This Privacy Policy describes how Matristation ("we," "us," or "our") collects, uses, and shares your information when you use our mobile application (the "App"). By using the App, you agree to the collection and use of information in accordance with this policy.',
      ),
      PolicySectionModel(
        title: '2. Information We Collect',
        content:
            'We collect various types of information to provide and improve our App and services to you:\n\n'
            '**Personal Data:** While using our App, we may ask you to provide us with certain personally identifiable information that can be used to contact or identify you. This may include, but is not limited to, your name, email address, phone number, and profile picture.\n\n'
            '**Usage Data:** We may also collect information on how the App is accessed and used ("Usage Data"). This Usage Data may include information such as your device\'s Internet Protocol address (e.g., IP address), device type, operating system, unique device identifiers, and other diagnostic data.',
      ),
      PolicySectionModel(
        title: '3. How We Use Your Information',
        content:
            'Matristation uses the collected data for various purposes:\n\n'
            '• To provide and maintain our App\n'
            '• To notify you about changes to our App\n'
            '• To allow you to participate in interactive features of our App when you choose to do so\n'
            '• To provide customer support\n'
            '• To gather analysis or valuable information so that we can improve our App\n'
            '• To monitor the usage of our App\n'
            '• To detect, prevent and address technical issues',
      ),
      PolicySectionModel(
        title: '4. Data Security',
        content:
            'The security of your data is important to us, but remember that no method of transmission over the Internet, or method of electronic storage is 100% secure. While we strive to use commercially acceptable means to protect your Personal Data, we cannot guarantee its absolute security.',
      ),
      PolicySectionModel(
        title: '5. Your Data Protection Rights',
        content:
            'Depending on your location, you may have the following data protection rights:\n\n'
            '• The right to access, update or to delete the information we have on you.\n'
            '• The right of rectification.\n'
            '• The right to withdraw consent.',
      ),
      PolicySectionModel(
        title: '6. Changes to This Privacy Policy',
        content:
            'We may update our Privacy Policy from time to time. We will notify you of any changes by posting the new Privacy Policy on this page. You are advised to review this Privacy Policy periodically for any changes. Changes to this Privacy Policy are effective when they are posted on this page.',
      ),
      PolicySectionModel(
        title: '7. Contact Us',
        content:
            'If you have any questions about this Privacy Policy, please contact us:\n\n'
            '• By email: support@matristation.com\n'
            '• By visiting this page on our website: www.matristation.com/contact',
      ),
    ]);
  }

  // Example: Method to fetch privacy policy from an API
  // Future<void> fetchPolicySections() async {
  //   try {
  //     final response = await http.get(Uri.parse('https://api.example.com/privacy-policy'));
  //     if (response.statusCode == 200) {
  //       final List<dynamic> data = jsonDecode(response.body);
  //       policySections.assignAll(data.map((json) => PolicySectionModel.fromJson(json)).toList());
  //     } else {
  //       Get.snackbar('Error', 'Failed to load privacy policy');
  //     }
  //   } catch (e) {
  //     Get.snackbar('Error', 'Failed to load privacy policy: $e');
  //   }
  // }
}