// lib/models/referral_model.dart
class ReferralModel {
  final String referralCode;

  ReferralModel({
    required this.referralCode,
  });

  // Factory method to create from JSON if API is involved
  factory ReferralModel.fromJson(Map<String, dynamic> json) {
    return ReferralModel(
      referralCode: json['referralCode'] ?? '',
    );
  }
}