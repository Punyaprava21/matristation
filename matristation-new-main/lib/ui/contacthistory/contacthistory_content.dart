import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/contacthistory_controller.dart';

class ContactHistoryContent extends StatelessWidget {
  final Color primaryColor;
  final Color accentColor;
  final Color textColor;
  final Color secondaryColor;
  final ContactHistoryController controller;

  const ContactHistoryContent({
    super.key,
    required this.primaryColor,
    required this.accentColor,
    required this.textColor,
    required this.secondaryColor,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          // Text(
          //   'Your Contact History',
          //   style: TextStyle(
          //     fontSize: 20,
          //     fontWeight: FontWeight.w500,
          //     color: textColor,
          //     letterSpacing: 0.3,
          //   ),
          // ),
          // const SizedBox(height: 8),
          // Text(
          //   'View and manage your past interactions.',
          //   style: TextStyle(
          //     fontSize: 16,
          //     color: textColor.withOpacity(0.7),
          //     letterSpacing: 0.2,
          //   ),
          // ),
          // const SizedBox(height: 24),

          // Search Bar
          TextFormField(
            controller: controller.searchController,
            decoration: InputDecoration(
              hintText: 'Search contact history...',
              hintStyle: TextStyle(color: textColor.withOpacity(0.3)),
              prefixIcon: Icon(Icons.search, color: primaryColor),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            ),
            style: TextStyle(color: textColor),
            onChanged: (value) => controller.filterContacts(value),
          ),
          const SizedBox(height: 24),

          Obx(
            () => controller.filteredContacts.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.filteredContacts.length,
                    itemBuilder: (context, index) {
                      final contact = controller.filteredContacts[index];
                      return _buildContactCard(context, contact);
                    },
                  ),
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                _showClearHistoryDialog(context);
              },
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.red[200]!),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.red[400],
                ),
              ),
              child: const Text('Clear History',style: TextStyle(color: Colors.green),),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactCard(BuildContext context, Contact contact) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          radius: 20,
          backgroundColor: secondaryColor.withOpacity(0.2),
          child: Text(
            contact.name[0].toUpperCase(),
            style: TextStyle(
              color: secondaryColor,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ),
        title: Text(
          contact.name,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
        subtitle: Text(
          '${contact.lastMessage} • ${contact.time}',
          style: TextStyle(
            fontSize: 12,
            color: textColor.withOpacity(0.6),
          ),
        ),
        trailing: IconButton(
          icon: Icon(Icons.message, color: accentColor),
          onPressed: () {
            Get.snackbar(
              'Message',
              'Opening chat with ${contact.name}',
              backgroundColor: accentColor,
              colorText: Colors.white,
              snackPosition: SnackPosition.TOP,
            );
          },
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 32),
          Icon(
            Icons.history_toggle_off,
            size: 64,
            color: textColor.withOpacity(0.4),
          ),
          const SizedBox(height: 16),
          Text(
            'No Contact History',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: textColor.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Your past interactions will appear here.',
            style: TextStyle(
              fontSize: 14,
              color: textColor.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }

  void _showClearHistoryDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Clear Contact History',
          style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
        ),
        content: Text(
          'Are you sure you want to clear your contact history? This action cannot be undone.',
          style: TextStyle(color: textColor.withOpacity(0.7)),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'Cancel',
              style: TextStyle(color: textColor.withOpacity(0.7)),
            ),
          ),
          TextButton(
            onPressed: () {
              controller.clearHistory();
              Get.back();
              Get.snackbar(
                'History Cleared',
                'Your contact history has been cleared.',
                backgroundColor: Colors.red[400],
                colorText: Colors.white,
                snackPosition: SnackPosition.TOP,
              );
            },
            child: Text(
              'Clear',
              style: TextStyle(
                  color: Colors.red[400], fontWeight: FontWeight.w600),
            ),
          ),
        ],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
