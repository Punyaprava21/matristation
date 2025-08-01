import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ContactHistoryController extends GetxController {
  final searchController = TextEditingController();
  final contacts = <Contact>[].obs;
  final filteredContacts = <Contact>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Sample data (replace with actual data from API or storage)
    contacts.assignAll([
      Contact(name: 'Alice Smith', lastMessage: 'Hey, how are you?', time: 'Yesterday'),
      Contact(name: 'Bob Johnson', lastMessage: 'Thanks for the chat!', time: '2 days ago'),
      Contact(name: 'Clara Brown', lastMessage: 'Let’s connect soon.', time: '1 week ago'),
    ]);
    filteredContacts.assignAll(contacts);
  }

  void filterContacts(String query) {
    if (query.isEmpty) {
      filteredContacts.assignAll(contacts);
    } else {
      filteredContacts.assignAll(
        contacts.where((contact) => contact.name.toLowerCase().contains(query.toLowerCase())).toList(),
      );
    }
  }

  void clearHistory() {
    contacts.clear();
    filteredContacts.clear();
    // Implement actual deletion logic (e.g., API call or storage update)
    print('Contact history cleared');
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}

class Contact {
  final String name;
  final String lastMessage;
  final String time;

  Contact({required this.name, required this.lastMessage, required this.time});
}