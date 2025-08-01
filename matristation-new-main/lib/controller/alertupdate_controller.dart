import 'package:get/get.dart';

class AlertsUpdateController extends GetxController {
  var isMatchMailExpanded = false.obs;
  var isPremiumMatchExpanded = false.obs;
  var isRecentVisitorExpanded = false.obs;
  var isShortlistedExpanded = false.obs;
  var isViewedProfileExpanded = false.obs;

  var matchMailFrequency = ''.obs;
  var premiumMatchFrequency = ''.obs;
  var recentVisitorFrequency = ''.obs;
  var shortlistedFrequency = ''.obs;
  var viewedProfileFrequency = ''.obs;

  void toggleMatchMail() => isMatchMailExpanded.value = !isMatchMailExpanded.value;
  void togglePremiumMatch() => isPremiumMatchExpanded.value = !isPremiumMatchExpanded.value;
  void toggleRecentVisitor() => isRecentVisitorExpanded.value = !isRecentVisitorExpanded.value;
  void toggleShortlisted() => isShortlistedExpanded.value = !isShortlistedExpanded.value;
  void toggleViewedProfile() => isViewedProfileExpanded.value = !isViewedProfileExpanded.value;

  void setMatchMailFrequency(String frequency) => matchMailFrequency.value = frequency;
  void setPremiumMatchFrequency(String frequency) => premiumMatchFrequency.value = frequency;
  void setRecentVisitorFrequency(String frequency) => recentVisitorFrequency.value = frequency;
  void setShortlistedFrequency(String frequency) => shortlistedFrequency.value = frequency;
  void setViewedProfileFrequency(String frequency) => viewedProfileFrequency.value = frequency;
}