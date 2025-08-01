import 'package:get/get.dart';
import 'package:matri_station/models/blockeduser_model.dart';

class BlockedUserController extends GetxController {
  // Observable variables for reactive state management
  final RxList<BlockedUser> blockedUsers = <BlockedUser>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchBlockedUsers(); // Fetch data on initialization
  }

  Future<void> fetchBlockedUsers() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      await Future.delayed(const Duration(seconds: 1));
      blockedUsers.assignAll([
        BlockedUser(
          id: '1',
          username: 'john_doe',
          blockedAt: DateTime.now().subtract(const Duration(days: 5)),
        ),
        BlockedUser(
          id: '2',
          username: 'jane_smith',
          blockedAt: DateTime.now().subtract(const Duration(days: 2)),
        ),
        BlockedUser(
          id: '3',
          username: 'alex_wilson',
          blockedAt: DateTime.now().subtract(const Duration(days: 1)),
        ),
      ]);

      // Example API integration:
      // import 'package:http/http.dart' as http;
      // import 'dart:convert';
      // final response = await http.get(Uri.parse('https://api.example.com/blocked-users'));
      // if (response.statusCode == 200) {
      //   blockedUsers.assignAll((jsonDecode(response.body) as List)
      //       .map((data) => BlockedUser(
      //             id: data['id'],
      //             username: data['username'],
      //             blockedAt: DateTime.parse(data['blockedAt']),
      //           ))
      //       .toList());
      // } else {
      //   throw Exception('Failed to fetch blocked users');
      // }
    } catch (e) {
      errorMessage.value = 'Unable to load blocked users. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }

  // Unblock a user
  Future<void> unblockUser(String userId) async {
    try {
      isLoading.value = true;

      // Simulate API call to unblock user
      await Future.delayed(const Duration(seconds: 1));

      // Example API integration:
      // await http.post(Uri.parse('https://api.example.com/unblock-user/$userId'));

      blockedUsers.removeWhere((user) => user.id == userId);
    } catch (e) {
      errorMessage.value = 'Failed to unblock user. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }

  // Clear error message
  void clearError() {
    errorMessage.value = '';
  }
}
