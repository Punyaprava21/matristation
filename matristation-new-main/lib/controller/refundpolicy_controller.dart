// lib/controllers/refund_policy_controller.dart
import 'package:get/get.dart';
import 'package:matri_station/models/refundsection_model.dart';


class RefundPolicyController extends GetxController {
  // Observable list of refund sections
  final refundSections = <RefundSectionModel>[].obs;
  // Observable last updated date
  final lastUpdated = 'July 18, 2025'.obs;

  @override
  void onInit() {
    super.onInit();
    // Initialize with sample data (replace with API call if needed)
    loadRefundSections();
  }

  void loadRefundSections() {
    // Sample data (can be replaced with API call)
    refundSections.addAll([
      RefundSectionModel(
        title: '1. Introduction',
        content:
            'Thank you for choosing Matristation! This Refund Policy outlines the terms under which you may request a refund for purchases made through our mobile application (the "App"). We strive to ensure your satisfaction, and this policy explains the conditions for refunds.',
      ),
      RefundSectionModel(
        title: '2. Eligibility for Refunds',
        content:
            'You may be eligible for a refund under the following conditions:\n\n'
            '• **Subscription Purchases:** Refunds for subscription purchases may be requested within 7 days of the initial purchase date, provided the subscription has not been used extensively.\n'
            '• **In-App Purchases:** Refunds for in-app purchases (e.g., premium features or credits) may be requested within 48 hours of purchase if the item has not been consumed or used.\n'
            '• **Technical Issues:** If you experience technical issues that prevent you from using the purchased service, you may request a refund, subject to verification by our support team.',
      ),
      RefundSectionModel(
        title: '3. Non-Refundable Items',
        content:
            'Certain items are non-refundable, including:\n\n'
            '• Subscriptions or in-app purchases that have been fully used or consumed.\n'
            '• Purchases made after the refund period has expired.\n'
            '• Promotional or discounted items, unless otherwise stated in the promotion terms.',
      ),
      RefundSectionModel(
        title: '4. Refund Process',
        content:
            'To request a refund, please follow these steps:\n\n'
            '• Contact our support team at support@matristation.com with your order details and reason for the refund request.\n'
            '• Provide any necessary information, such as your account details or purchase receipt.\n'
            '• Our team will review your request and respond within 5-7 business days.\n\n'
            'Approved refunds will be processed to the original payment method within 10 business days.',
      ),
      RefundSectionModel(
        title: '5. Cancellation of Subscriptions',
        content:
            'You may cancel your subscription at any time through the App’s settings or by contacting our support team. Cancellation will take effect at the end of the current billing cycle, and no further charges will be applied. Refunds for the remaining subscription period are not provided unless eligible under Section 2.',
      ),
      RefundSectionModel(
        title: '6. Changes to This Refund Policy',
        content:
            'We may update our Refund Policy from time to time. We will notify you of any changes by posting the updated policy on this page. You are advised to review this Refund Policy periodically for any changes. Changes are effective when posted.',
      ),
      RefundSectionModel(
        title: '7. Contact Us',
        content:
            'If you have any questions about this Refund Policy, please contact us:\n\n'
            '• By email: support@matristation.com\n'
            '• By visiting this page on our website: www.matristation.com/contact',
      ),
    ]);
  }

  // Example: Method to fetch refund policy from an API
  // Future<void> fetchRefundSections() async {
  //   try {
  //     final response = await http.get(Uri.parse('https://api.example.com/refund-policy'));
  //     if (response.statusCode == 200) {
  //       final List<dynamic> data = jsonDecode(response.body);
  //       refundSections.assignAll(data.map((json) => RefundSectionModel.fromJson(json)).toList());
  //     } else {
  //       Get.snackbar('Error', 'Failed to load refund policy');
  //     }
  //   } catch (e) {
  //     Get.snackbar('Error', 'Failed to load refund policy: $e');
  //   }
  // }
}