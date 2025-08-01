
import 'package:flutter/material.dart';

class TransactionModel {
  final String description;
  final String amount;
  final String date;
  final String type;
  final IconData icon;
  final Color color;

  TransactionModel({
    required this.description,
    required this.amount,
    required this.date,
    required this.type,
    required this.icon,
    required this.color,
  });

  // Factory method to create from JSON if API is involved
  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      description: json['description'] ?? '',
      amount: json['amount'] ?? '',
      date: json['date'] ?? '',
      type: json['type'] ?? '',
      icon: _getIcon(json['icon']),
      color: _getColor(json['color']),
    );
  }

  // Helper method to map icon strings to IconData
  static IconData _getIcon(String? iconType) {
    switch (iconType) {
      case 'subscriptions':
        return Icons.subscriptions_outlined;
      case 'card_giftcard':
        return Icons.card_giftcard_outlined;
      case 'shopping_cart':
        return Icons.shopping_cart_outlined;
      case 'account_balance_wallet':
        return Icons.account_balance_wallet_outlined;
      case 'file_download':
        return Icons.file_download_outlined;
      default:
        return Icons.info_outlined;
    }
  }

  // Helper method to map color strings to Color
  static Color _getColor(String? colorName) {
    switch (colorName) {
      case 'red':
        return Colors.red;
      case 'green':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}
