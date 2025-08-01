import 'package:get/get.dart';

class CommunicationSettingController extends GetxController {
  var isAppNotificationsEnabled = false.obs;
  var isEmailEnabled = false.obs;

  void toggleAppNotifications(bool value) => isAppNotificationsEnabled.value = value;
  void toggleEmail(bool value) => isEmailEnabled.value = value;
}