import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/smshistory_controller.dart';

class SmsHistoryContent extends StatelessWidget {
  final Color primaryColor;
  final Color accentColor;
  final Color textColor;
  final Color secondaryColor;
  final SmsHistoryController controller;

  const SmsHistoryContent({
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
          //   'SMS History',
          //   style: TextStyle(
          //     fontSize: 22,
          //     fontWeight: FontWeight.w700,
          //     color: textColor,
          //     letterSpacing: 0.3,
          //   ),
          // ),
          // const SizedBox(height: 8),
          // Text(
          //   'Review your sent and received messages.',
          //   style: TextStyle(
          //     fontSize: 14,
          //     color: textColor.withOpacity(0.7),
          //     letterSpacing: 0.2,
          //   ),
          // ),
          // const SizedBox(height: 24),

          // Search Bar
          TextFormField(
            controller: controller.searchController,
            decoration: InputDecoration(
              hintText: 'Search SMS history...',
              hintStyle: TextStyle(color: textColor.withOpacity(0.5)),
              prefixIcon: Icon(Icons.search, color: accentColor),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            style: TextStyle(color: textColor),
            onChanged: (value) => controller.filterMessages(value),
          ),
          const SizedBox(height: 24),

          // SMS History List
          Obx(
            () => controller.filteredMessages.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.filteredMessages.length,
                    itemBuilder: (context, index) {
                      final message = controller.filteredMessages[index];
                      return _buildMessageCard(context, message);
                    },
                  ),
          ),
          const SizedBox(height: 32),

          // Clear History Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                _showClearHistoryDialog(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: accentColor, // Green button
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 2,
                textStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              child: const Text(
                'Clear SMS History',
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageCard(BuildContext context, SmsMessage message) {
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
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        leading: CircleAvatar(
          radius: 24,
          backgroundColor: secondaryColor.withOpacity(0.2),
          child: Icon(
            message.isSent ? Icons.arrow_upward : Icons.arrow_downward,
            color: secondaryColor,
            size: 20,
          ),
        ),
        title: Text(
          message.recipient,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              message.content,
              style: TextStyle(
                fontSize: 14,
                color: textColor.withOpacity(0.6),
                overflow: TextOverflow.ellipsis,
              ),
              maxLines: 1,
            ),
            const SizedBox(height: 4),
            Text(
              message.time,
              style: TextStyle(
                fontSize: 12,
                color: textColor.withOpacity(0.5),
              ),
            ),
          ],
        ),
        trailing: IconButton(
          icon: Icon(Icons.info_outline, color: accentColor), // Green icon
          onPressed: () {
            Get.snackbar(
              'Message Details',
              'Viewing details for message to ${message.recipient}',
              backgroundColor: accentColor, // Green snackbar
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
            Icons.message_outlined,
            size: 64,
            color: textColor.withOpacity(0.4),
          ),
          const SizedBox(height: 16),
          Text(
            'No SMS History',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: textColor.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Your sent and received messages will appear here.',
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
          'Clear SMS History',
          style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
        ),
        content: Text(
          'Are you sure you want to clear your SMS history? This action cannot be undone.',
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
          ElevatedButton(
            onPressed: () {
              controller.clearHistory();
              Get.back();
              Get.snackbar(
                'History Cleared',
                'Your SMS history has been cleared.',
                backgroundColor: accentColor, // Green snackbar
                colorText: Colors.white,
                snackPosition: SnackPosition.TOP,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: accentColor, // Green button
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text(
              'Clear',
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
            ),
          ),
        ],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
