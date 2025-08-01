import 'package:get/get.dart';

class AppNotificationsController extends GetxController {
  var isRequestEnabled = false.obs;
  var isShortlistEnabled = false.obs;
  var isProfileViewsEnabled = false.obs;
  var isInterestAcceptanceEnabled = false.obs;
  var isRecentlyJoinedEnabled = false.obs;
  var isDailyMatchesEnabled = false.obs;

  void toggleRequest(bool value) => isRequestEnabled.value = value;
  void toggleShortlist(bool value) => isShortlistEnabled.value = value;
  void toggleProfileViews(bool value) => isProfileViewsEnabled.value = value;
  void toggleInterestAcceptance(bool value) => isInterestAcceptanceEnabled.value = value;
  void toggleRecentlyJoined(bool value) => isRecentlyJoinedEnabled.value = value;
  void toggleDailyMatches(bool value) => isDailyMatchesEnabled.value = value;
}