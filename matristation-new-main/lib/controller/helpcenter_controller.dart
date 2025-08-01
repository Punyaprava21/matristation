import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HelpCenterController extends GetxController {
  final searchController = TextEditingController();
  final faqs = <FAQ>[].obs;
  final filteredFAQs = <FAQ>[].obs;
  final expandedFAQIndex = (-1).obs;

  @override
  void onInit() {
    super.onInit();
    // Sample FAQ data (replace with actual data from API or storage)
    faqs.assignAll([
      FAQ(
        question: 'How do I update my profile?',
        answer:
            'To update your profile, go to the Account Settings screen, edit your details, and save the changes.',
      ),
      FAQ(
        question: 'How can I contact a match?',
        answer:
            'You can contact a match by sending a message through the chat feature or viewing their contact details if shared.',
      ),
      FAQ(
        question: 'What are the benefits of upgrading?',
        answer:
            'Upgrading to a premium plan unlocks unlimited profile views, messaging, and enhanced visibility.',
      ),
      FAQ(
        question: 'How do I delete my account?',
        answer:
            'Go to Account Settings and select the "Delete Account" option. Confirm the action to permanently delete your account.',
      ),
    ]);
    filteredFAQs.assignAll(faqs);
  }

  void filterFAQs(String query) {
    if (query.isEmpty) {
      filteredFAQs.assignAll(faqs);
    } else {
      filteredFAQs.assignAll(
        faqs
            .where((faq) =>
                faq.question.toLowerCase().contains(query.toLowerCase()) ||
                faq.answer.toLowerCase().contains(query.toLowerCase()))
            .toList(),
      );
    }
    expandedFAQIndex.value = -1; // Reset expanded state on search
  }

  void expandFAQ(int index) {
    expandedFAQIndex.value = index;
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}

class FAQ {
  final String question;
  final String answer;

  FAQ({required this.question, required this.answer});
}
