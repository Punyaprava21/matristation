import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SmsHistoryController extends GetxController {
  final searchController = TextEditingController();
  final messages = <SmsMessage>[].obs;
  final filteredMessages = <SmsMessage>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Sample data (replace with actual data from API or storage)
    messages.assignAll([
      SmsMessage(
        recipient: 'Alice Smith',
        content: 'Hi, let’s connect soon!',
        time: '2025-07-30 14:30',
        isSent: true,
      ),
      SmsMessage(
        recipient: 'Bob Johnson',
        content: 'Thanks for your message.',
        time: '2025-07-29 09:15',
        isSent: false,
      ),
      SmsMessage(
        recipient: 'Clara Brown',
        content: 'Looking forward to meeting.',
        time: '2025-07-25 17:00',
        isSent: true,
      ),
    ]);
    filteredMessages.assignAll(messages);
  }

  void filterMessages(String query) {
    if (query.isEmpty) {
      filteredMessages.assignAll(messages);
    } else {
      filteredMessages.assignAll(
        messages
            .where((message) =>
                message.recipient.toLowerCase().contains(query.toLowerCase()) ||
                message.content.toLowerCase().contains(query.toLowerCase()))
            .toList(),
      );
    }
  }

  void clearHistory() {
    messages.clear();
    filteredMessages.clear();
    searchController.clear();
    // Implement actual deletion logic (e.g., API call or storage update)
    print('SMS history cleared');
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}

class SmsMessage {
  final String recipient;
  final String content;
  final String time;
  final bool isSent;

  SmsMessage({
    required this.recipient,
    required this.content,
    required this.time,
    required this.isSent,
  });
}