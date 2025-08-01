import 'package:get/get.dart';

class AccountSettingsController extends GetxController {
  void onBlockedProfileTap() {
    // Handle Blocked Profile action
    Get.snackbar('Blocked Profile', 'Tapped Blocked Profile');
  }

  void onIgnoredProfileTap() {
    // Handle Ignored Profile action
    Get.snackbar('Ignored Profile', 'Tapped Ignored Profile');
  }

  void onCallPreferenceTap() {
    // Handle Call Preference action
    Get.snackbar('Call Preference', 'Tapped Call Preference');
  }

  void onChangedPasswordTap() {
    // Handle Changed Password action
    Get.snackbar('Changed Password', 'Tapped Changed Password');
  }

  void onDeactivateHideAccountTap() {
    // Handle Deactivate/Hide Account action
    Get.snackbar('Deactivate/Hide Account', 'Tapped Deactivate/Hide Account');
  }

  void onDeleteAccountTap() {
    // Handle Delete Account action
    Get.snackbar('Delete Account', 'Tapped Delete Account');
  }
}