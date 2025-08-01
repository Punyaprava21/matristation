// lib/controllers/wallet_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/models/wallet_model.dart';


class WalletController extends GetxController {
  // Observable list of transactions
  final transactions = <TransactionModel>[].obs;
  // Observable current balance
  final currentBalance = 125.75.obs;

  @override
  void onInit() {
    super.onInit();
    // Initialize with sample data (replace with API call if needed)
    loadTransactions();
  }

  void loadTransactions() {
    // Sample data (can be replaced with API call)
    transactions.addAll([
      TransactionModel(
        description: 'Premium Subscription',
        amount: '- \$9.99',
        date: 'July 15, 2025',
        type: 'debit',
        icon: Icons.subscriptions_outlined,
        color: Colors.red,
      ),
      TransactionModel(
        description: 'Referral Bonus',
        amount: '+ \$5.00',
        date: 'July 10, 2025',
        type: 'credit',
        icon: Icons.card_giftcard_outlined,
        color: Colors.green,
      ),
      TransactionModel(
        description: 'In-App Purchase',
        amount: '- \$2.49',
        date: 'July 08, 2025',
        type: 'debit',
        icon: Icons.shopping_cart_outlined,
        color: Colors.red,
      ),
      TransactionModel(
        description: 'Top-up from Bank',
        amount: '+ \$20.00',
        date: 'July 01, 2025',
        type: 'credit',
        icon: Icons.account_balance_wallet_outlined,
        color: Colors.green,
      ),
      TransactionModel(
        description: 'Data Export Fee',
        amount: '- \$0.99',
        date: 'June 28, 2025',
        type: 'debit',
        icon: Icons.file_download_outlined,
        color: Colors.red,
      ),
    ]);
  }

  // Example: Method to fetch transactions from an API
  // Future<void> fetchTransactions() async {
  //   try {
  //     final response = await http.get(Uri.parse('https://api.example.com/transactions'));
  //     if (response.statusCode == 200) {
  //       final List<dynamic> data = jsonDecode(response.body);
  //       transactions.assignAll(data.map((json) => TransactionModel.fromJson(json)).toList());
  //     }
  //   } catch (e) {
  //     Get.snackbar('Error', 'Failed to load transactions: $e');
  //   }
  // }

  // Action methods for wallet actions
  void addFunds() {
    Get.snackbar(
      'Add Funds',
      'Feature coming soon!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void sendFunds() {
    Get.snackbar(
      'Send Funds',
      'Feature coming soon!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void viewHistory() {
    Get.snackbar(
      'History',
      'Viewing full transaction history!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // Example: Method to clear transactions
  void clearTransactions() {
    transactions.clear();
  }
}