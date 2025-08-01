import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UpgradeNowController extends GetxController {
  final plans = <SubscriptionPlan>[].obs;
  final selectedPlan = Rx<SubscriptionPlan?>(null);
  
  var accentColor;

  @override
  void onInit() {
    super.onInit();
    
    plans.assignAll([
      SubscriptionPlan(
        name: 'Basic',
        price: 9.99,
        features: [
          'View up to 10 profiles daily',
          'Send 5 messages per day',
          'Basic profile visibility',
        ],
        isPopular: false,
      ),
      SubscriptionPlan(
        name: 'Premium',
        price: 19.99,
        features: [
          'Unlimited profile views',
          'Send unlimited messages',
          'Enhanced profile visibility',
          'Priority customer support',
        ],
        isPopular: true,
      ),
      SubscriptionPlan(
        name: 'Elite',
        price: 29.99,
        features: [
          'All Premium features',
          'Verified badge',
          'Advanced match filters',
          'Exclusive events access',
        ],
        isPopular: false,
      ),
    ]);
  }

  void selectPlan(SubscriptionPlan plan) {
    selectedPlan.value = plan;
  }

  void subscribeToPlan() {
    if (selectedPlan.value == null) return;
  
    print('Subscribed to ${selectedPlan.value!.name} plan for \$${selectedPlan.value!.price}/month');
    Get.snackbar(
      'Success',
      'You have subscribed to the ${selectedPlan.value!.name} plan!',
      backgroundColor: Get.find<UpgradeNowController>().accentColor, // Green snackbar
      colorText: Colors.white,
      snackPosition: SnackPosition.TOP,
    );
    
  }
}

class SubscriptionPlan {
  final String name;
  final double price;
  final List<String> features;
  final bool isPopular;

  SubscriptionPlan({
    required this.name,
    required this.price,
    required this.features,
    required this.isPopular,
  });
}