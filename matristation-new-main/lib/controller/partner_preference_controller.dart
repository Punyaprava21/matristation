import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../services/user_data_post/post_user_data_service.dart';

class PartnerPreferencesController extends GetxController {
  final partnerAgeFromController = TextEditingController();
  final partnerAgeToController = TextEditingController();
  final partnerHeightFromController = TextEditingController();
  final partnerHeightToController = TextEditingController();
  final partnerMotherTongueController = TextEditingController();

  var partnerMaritalStatus = <String>[].obs;
  var partnerHaveChildren = ''.obs;
  var partnerPhysicalStatus = ''.obs;

// Partner Preferences - Religion & Caste
  final partnerReligionController = TextEditingController();
  final partnerCasteController = TextEditingController();
  final partnerSubcasteController = TextEditingController();
  final partnerStarController = TextEditingController();
  var partnerDosham = ''.obs;

// Partner Preferences - Education & Career
  final partnerEducationController = TextEditingController();
  final partnerEmploymentTypeController = TextEditingController();
  final partnerAnnualIncomeController = TextEditingController();

// Partner Preferences - Location
  final partnerCountryController = TextEditingController();
  final partnerStateController = TextEditingController();
  final partnerCityController = TextEditingController();

// Partner Preferences - Lifestyle
  var partnerEatingHabit = ''.obs;
  var partnerSmokingHabit = ''.obs;
  var partnerDrinkingHabit = ''.obs;
  var partnerAgeFrom = ''.obs;
  var partnerAgeTo = ''.obs;
  var partnerHeightFrom = ''.obs;
  var partnerHeightTo = ''.obs;
  var partnerMotherTongue = ''.obs;
  var partnerReligion = ''.obs;
  var partnerCaste = ''.obs;
  var partnerSubcaste = ''.obs;
  var partnerStar = ''.obs;
  var partnerEducation = ''.obs;
  var partnerEmploymentType = ''.obs;
  var partnerCountry = ''.obs;
  var partnerState = ''.obs;
  var partnerCity = ''.obs;
  var partnerLifestyleHabits = ''.obs;

  final partnerLifestyleHabitsController = TextEditingController();

// Partner Preferences - Expectations
  final partnerOtherExpectationsController = TextEditingController();

  /// ✅ Call API to save partner preferences
  Future<void> submitPartnerPreference() async {
    try {
      final data = {
        "age_from": partnerAgeFromController.text.trim(),
        "age_to": partnerAgeToController.text.trim(),
        "height_from": partnerHeightFromController.text.trim(),
        "height_to": partnerHeightToController.text.trim(),
        "marital_status":
            partnerMaritalStatus.isNotEmpty ? partnerMaritalStatus.first : "",
        "have_children":
            partnerHaveChildren.value.trim().toLowerCase() == 'yes',
        "mother_tongue": partnerMotherTongueController.text.trim(),
        "physical_status": partnerPhysicalStatus.value ?? "",
        "religion": partnerReligionController.text.trim(),
        "caste": partnerCasteController.text.trim(),
        "sub_caste": partnerSubcasteController.text.trim(),
        "nakshatra": partnerStarController.text.trim(),
        "dosham": partnerDosham.value ?? "",
        "education": partnerEducationController.text.trim(),
        "employment_type": partnerEmploymentTypeController.text.trim(),
        "annual_income": partnerAnnualIncomeController.text.trim(),
        "country": partnerCountryController.text.trim(),
        "state": partnerStateController.text.trim(),
        "city_district": partnerCityController.text.trim(),
        "eating_habit": partnerEatingHabit.value ?? "",
        "smoking_habit": partnerSmokingHabit.value ?? "",
        "drinking_habit": partnerDrinkingHabit.value ?? "",
        "lifestyle_habit": partnerLifestyleHabitsController.text.trim(),
        "expectation": partnerOtherExpectationsController.text.trim(),
      };

      print("📤 Partner Preferences Payload: $data");

      final result = await ProfileApiService().savePartnerPreference(data);

      print("✅ API Success: ${result['message']}");
      print("📈 Completion: ${result['completion']}");

      // Update state if needed

      Get.snackbar(
        'Success',
        result['message'],
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      print("the partner error is $e");

      Get.snackbar(
        'Error',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}
