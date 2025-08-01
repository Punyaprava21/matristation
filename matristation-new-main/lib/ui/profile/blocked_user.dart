import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:matri_station/controller/blockeduser_controller.dart';
import 'package:matri_station/ui/profile/blockeduserlist.dart';

import 'package:matri_station/widget/custom_app_bar_other_page.dart';

class BlockedUserScreen extends StatelessWidget {
  const BlockedUserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize the controller
    final BlockedUserController controller = Get.put(BlockedUserController());

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: const CustomAppBarWidget(title: 'Blocked Users'),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(
              color: Colors.blueGrey,
            ),
          );
        }
        if (controller.errorMessage.value.isNotEmpty) {
          return _buildErrorState(controller);
        }
        if (controller.blockedUsers.isEmpty) {
          return _buildEmptyState();
        }
        return _buildBlockedUsersList(controller);
      }),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.block_outlined,
            size: 100,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'No Blocked Users',
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: Colors.grey[800],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'You haven\'t blocked any users yet.',
            style: GoogleFonts.poppins(
              fontSize: 16,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(BlockedUserController controller) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 100,
            color: Colors.red[400],
          ),
          const SizedBox(height: 16),
          Text(
            'Something Went Wrong',
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: Colors.grey[800],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            controller.errorMessage.value,
            style: GoogleFonts.poppins(
              fontSize: 16,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              controller.clearError();
              controller.fetchBlockedUsers();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueGrey[700],
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            child: Text(
              'Retry',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBlockedUsersList(BlockedUserController controller) {
    return RefreshIndicator(
      onRefresh: controller.fetchBlockedUsers,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: controller.blockedUsers.length,
        itemBuilder: (context, index) {
          final user = controller.blockedUsers[index];
          return BlockedUserListItem(
            user: user,
            controller: controller,
          );
        },
      ),
    );
  }
}
