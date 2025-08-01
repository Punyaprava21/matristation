import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/services/token_helper.dart';
import 'package:matri_station/ui/formfillup/partner_preferences_screen.dart';

import '../services/user_data_post/post_user_data_service.dart';

class RegistrationController extends GetxController {
  // Basic Details
  final fullNameController = TextEditingController();

  final chestController = TextEditingController();
  final waistController = TextEditingController();
  final noOfChildrenController = TextEditingController();
  final bloodGroupController = TextEditingController();

  var selectedGender = ''.obs;
  RxDouble height = 165.0.obs;
  RxDouble weight = 60.0.obs;
  RxDouble chest = 165.0.obs;
  RxDouble waist = 150.0.obs;
  var selectedMaritalStatus = ''.obs;
  var selectedbloodGroupController = ''.obs;
  var selectedNakshatraController = ''.obs;
  var selectedRasiMoonController = ''.obs;
  var selectedReligionController = ''.obs;
  var selectedCasteController = ''.obs;
  var selectedSubCasteController = ''.obs;
  var selectedGothraController = ''.obs;
  var selectedMotherTongueController = ''.obs;
  var selectedCountryController = ''.obs;
  var selectedStateController = ''.obs;
  var selectedDistrictCityController = ''.obs;
  var selectedhighestqualificationController = ''.obs;
  var selectedinstitutionNameController = ''.obs;
  var selectedEmployedInController = ''.obs;
  var selectedOrganizationController = ''.obs;

  var selectedDesignationController = ''.obs;
  var selectedbodytypeController = ''.obs;
  var selectedcomplexionController = ''.obs;
  var selectedeatinghabitController = ''.obs;

  var hasChildren = ''.obs;
  var profileCreatedBy = ''.obs;
  var hasSpecs = false.obs;
  var hasDisability = false.obs;

  // Birth Details
  final birthPlaceController = TextEditingController();
  final ageController = TextEditingController();
  Rxn<DateTime> selectedBirthDate = Rxn<DateTime>();
  final nakshatraController = TextEditingController();
  final rasiController = TextEditingController();

  var isManglik = ''.obs;
  var horoscopePrivacy = ''.obs;

  // Contact Details
  final mobileController = TextEditingController();
  final alternateMobileController = TextEditingController();
  final emailController = TextEditingController();
  final facebookIdController = TextEditingController();

  var hasWhatsApp = false.obs;
  var isVerifiedOTP = false.obs;

  // Religion & Caste
  final religionController = TextEditingController();
  final casteController = TextEditingController();
  final subCasteController = TextEditingController();
  final gothraController = TextEditingController();
  final motherTongueController = TextEditingController();

  // // Location
  // final countryController = TextEditingController();
  // final stateController = TextEditingController();
  // final cityController = TextEditingController();
  final pinController = TextEditingController();
  final citizenshipController = TextEditingController();
  final presentAddressController = TextEditingController();

  var willingnessToRelocate = false.obs;

  // // Education & Career
  // final highestQualificationController = TextEditingController();
  // final institutionNameController = TextEditingController();
  final additionalDegreesController = TextEditingController();
  // final organizationController = TextEditingController();
  // final designationController = TextEditingController();
  final annualIncomeController = TextEditingController();

  var employedIn = ''.obs;
  var currencyType = 'INR'.obs;
  var keepIncomePrivate = false.obs;

  // Family Details
  final fatherNameController = TextEditingController();
  final motherNameController = TextEditingController();
  final noOfBrothersController = TextEditingController();
  final noOfSistersController = TextEditingController();
  final familyIncomeController = TextEditingController();

  var fatherOccupation = ''.obs;
  var motherOccupation = ''.obs;
  var brothersMaritalStatus = ''.obs;
  var sistersMaritalStatus = ''.obs;
  var familyType = ''.obs;
  var familyValues = ''.obs;
  var selectedfamilyvaluesController = ''.obs;
  var selectedfamilytypeController = ''.obs;

  // Lifestyle & Personal Habits
  final hobbiesController = TextEditingController();
  final interestsController = TextEditingController();
  final languagesKnownController = TextEditingController();

  var bodyType = ''.obs;
  var complexion = ''.obs;
  var eatingHabit = ''.obs;
  var smokeHabit = false.obs;
  var drinkHabit = false.obs;
  var hobbies = ''.obs;
  var interests = ''.obs;
  var languagesKnown = ''.obs;

  // Asset Details
  var agricultureLand = ''.obs;
  var houseBuilding = ''.obs;
  var commercialComplex = ''.obs;
  var twoWheeler = ''.obs;
  var threeWheeler = ''.obs;
  var fourWheeler = ''.obs;

  // About Yourself
  final aboutYourselfController = TextEditingController();

  // Current step
  var step = 0.obs;

  // Navigation
  void goToNextPage(Widget page) {
    step.value++;
    Get.to(() => page);
  }

  void goBack() {
    step.value--;
    Get.back();
  }

  void updateHeight(double value) => height.value = value;
  void updateWeight(double value) => weight.value = value;
  void updateChest(double value) => chest.value = value;

  void setDateOfBirth(DateTime date) {
    selectedBirthDate.value = date;
  }

  bool validateBasicDetails() {
    return fullNameController.text.isNotEmpty;
  }

  bool validateBirthDetails() {
    return selectedBirthDate.value != null;
  }

  bool validateContactDetails() {
    return mobileController.text.isNotEmpty;
  }

  bool validateReligionCaste() {
    return selectedReligionController.isNotEmpty;
  }

  bool validateLocation() {
    return selectedCountryController.isNotEmpty;
  }

  bool validateEducationCareer() {
    return selectedhighestqualificationController.isNotEmpty;
  }

  bool validateFamilyDetails() {
    return fatherNameController.text.isNotEmpty;
  }

  bool validateLifestyle() {
    return bodyType.isNotEmpty;
  }

  bool validateAssets() {
    return agricultureLand.value.isNotEmpty;
  }

  bool validateAbout() {
    return aboutYourselfController.text.isNotEmpty;
  }

  Map<String, dynamic> toJson() {
    return {
      "full_name": fullNameController.text,
      "gender": selectedGender.value,
      "height": height.value.toStringAsFixed(1),
      "weight": weight.value.toStringAsFixed(1),
      "chest": chest.value.toStringAsFixed(1),
      "waist": waist.value.toStringAsFixed(1),
      "marital_status": 'divorced',
      "no_of_children": noOfChildrenController.text,
      "is_children_living": true,
      "profile_created_for": profileCreatedBy.value,
      "blood_group": bloodGroupController.text,
      "specs_lenses": hasSpecs.value ? "Yes" : "No",
      "any_disability": hasDisability.value,
      "dob": selectedBirthDate.value?.toIso8601String(),
      "age": ageController.text,
      "birthplace": birthPlaceController.text,
      "nakshatra_star": nakshatraController.text,
      "rasi_moon": rasiController.text,
      "mangalik": false,
      "horoscope_visible": false,
      "alternative_phone_no": alternateMobileController.text,
      "facebook_id": facebookIdController.text,
      "religion": religionController.text,
      "caste": casteController.text,
      "sub_caste": subCasteController.text,
      "gotra": gothraController.text,
      "mother_tongue": motherTongueController.text,
      "country": selectedCountryController,
      "state": selectedStateController,
      "city_district": selectedDistrictCityController,
      "pincode": pinController.text,
      "citizenship": citizenshipController.text,
      "present_address_latitude": null,
      "present_address_longitude": null,
      "willing_to_abroad_or_relocate": willingnessToRelocate.value,
      "highest_qualification": selectedhighestqualificationController,
      "institute_name": selectedinstitutionNameController,
      "additional_degrees": additionalDegreesController.text,
      "employed_in": employedIn.value,
      "organization": selectedOrganizationController,
      "designation": selectedDesignationController,
      "currency_type": currencyType.value,
      "annual_income": annualIncomeController.text,
      "is_income_visible": !keepIncomePrivate.value,
      "fathers_name": fatherNameController.text,
      "fathers_occupation": fatherOccupation.value,
      "mothers_name": motherNameController.text,
      "mothers_occupation": motherOccupation.value,
      "no_of_brothers": noOfBrothersController.text,
      "brothers_marital_status": brothersMaritalStatus.value,
      "no_of_sisters": noOfSistersController.text,
      "sisters_marital_status": sistersMaritalStatus.value,
      "family_type": familyType.value,
      "family_value": familyValues.value,
      "family_income": familyIncomeController.text,
      "body_type": selectedbodytypeController,
      "complexion": selectedcomplexionController,
      "eating_habit": selectedeatinghabitController,
      "smoke_habit": smokeHabit.value,
      "drink_habit": drinkHabit.value,
      "hobbies": hobbiesController.text,
      "interests": interestsController.text,
      "languages_known": languagesKnownController.text,
      "agricultural_land": agricultureLand.value,
      "house_building": houseBuilding.value,
      "commercial_complex": commercialComplex.value,
      "two_wheelers": twoWheeler.value,
      "three_wheelers": threeWheeler.value,
      "four_wheelers": fourWheeler.value,
      "about_yourself": aboutYourselfController.text,
    };
  }

  Future<void> submitFinalProfile() async {
    try {
      final token = await TokenHelper
          .getToken(); // ✅ Replace this with real token from GetStorage, etc.

      print("📤 Sending Registration Data:");
      print(jsonEncode(toJson()));

      final response = await ProfileApiService.submitProfile(
        body: toJson(),
        token: token!,
      );

      print("✅ Submitted: ${response['message']}");
      Get.snackbar("Success", response['message']);
    } catch (e) {
      print("❌ Error: $e");
      Get.snackbar("Error", e.toString());
      Get.to(PartnerPreferencesScreen());
    }
  }

  @override
  void onClose() {
    // Dispose all controllers
    fullNameController.dispose();
    chestController.dispose();
    waistController.dispose();
    noOfChildrenController.dispose();
    bloodGroupController.dispose();
    ageController.dispose();
    nakshatraController.dispose();
    rasiController.dispose();
    mobileController.dispose();
    alternateMobileController.dispose();
    emailController.dispose();
    facebookIdController.dispose();
    religionController.dispose();
    casteController.dispose();
    subCasteController.dispose();
    gothraController.dispose();
    motherTongueController.dispose();
    selectedCountryController;
    selectedStateController;
    selectedDistrictCityController;
    pinController.dispose();
    citizenshipController.dispose();
    presentAddressController.dispose();

    // Education & Career
    selectedhighestqualificationController;
    selectedinstitutionNameController;
    additionalDegreesController.dispose();
    selectedOrganizationController;
    selectedDesignationController;
    annualIncomeController.dispose();

    // Family Details
    fatherNameController.dispose();
    motherNameController.dispose();
    noOfBrothersController.dispose();
    noOfSistersController.dispose();
    familyIncomeController.dispose();

    // Lifestyle
    selectedbodytypeController;
    selectedcomplexionController;
    selectedeatinghabitController;
    hobbiesController.dispose();
    interestsController.dispose();
    languagesKnownController.dispose();

    // About Yourself
    aboutYourselfController.dispose();

    super.onClose();
  }
}
