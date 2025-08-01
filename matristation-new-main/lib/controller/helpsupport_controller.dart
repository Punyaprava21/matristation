import 'package:get/get.dart';

class HelpSupportController extends GetxController {
  var isTestsExpanded = false.obs;
  var isProfileExpanded = false.obs;
  var isRegistrationExpanded = false.obs;

  void toggleTests() => isTestsExpanded.value = !isTestsExpanded.value;
  void toggleProfile() => isProfileExpanded.value = !isProfileExpanded.value;
  void toggleRegistration() => isRegistrationExpanded.value = !isRegistrationExpanded.value;
}