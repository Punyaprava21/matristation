import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/match_controller.dart';

class CustomSearchController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final MatchController matchController = Get.find<MatchController>();

  var searchQuery = ''.obs;
  var isSearching = false.obs;
  var searchResults = <MatchProfile>[].obs;
  var searchSuggestions = <String>[].obs;
  var recentSearches = <String>[].obs;
  var isShowingSuggestions = true.obs;

  // Sample search suggestions
  final List<String> allSuggestions = [
    'Recently Joined',
    'Verified Profiles',
    'Premium Members',
    'Same City',
    'Same State',
    'Similar Education',
    'Similar Profession',
    'Age 25-30',
    'Height 5\'2" - 5\'6"',
    'Never Married',
    'Hindu Brahmin',
    'Sikh Khalsa',
    'Engineer',
    'Doctor',
    'Teacher',
    'Business Person',
    'Mumbai',
    'Delhi',
    'Bangalore',
    'Chennai',
    'Hyderabad',
    'Pune',
  ];

  @override
  void onInit() {
    super.onInit();
    _loadRecentSearches();
    _generateSuggestions();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  void _loadRecentSearches() {
    // In real app, load from SharedPreferences
    recentSearches.value = [
      'Recently Joined',
      'Verified Profiles',
      'Same City',
      'Engineer',
      'Mumbai',
    ];
  }

  void _generateSuggestions() {
    // Generate suggestions based on current query
    if (searchQuery.value.isEmpty) {
      searchSuggestions.value = allSuggestions.take(8).toList();
    } else {
      searchSuggestions.value = allSuggestions
          .where((suggestion) => suggestion
              .toLowerCase()
              .contains(searchQuery.value.toLowerCase()))
          .take(8)
          .toList();
    }
  }

  void onSearchChanged(String query) {
    searchQuery.value = query;
    _generateSuggestions();

    if (query.isEmpty) {
      isShowingSuggestions.value = true;
      searchResults.clear();
    } else {
      _performSearch(query);
    }
  }

  void _performSearch(String query) {
    isSearching.value = true;
    isShowingSuggestions.value = false;

    // Simulate API search
    Future.delayed(Duration(milliseconds: 800), () {
      // Filter profiles based on search query
      List<MatchProfile> filteredProfiles = matchController.profiles
          .where((profile) =>
              profile.name.toLowerCase().contains(query.toLowerCase()) ||
              profile.address.toLowerCase().contains(query.toLowerCase()) ||
              profile.education.toLowerCase().contains(query.toLowerCase()) ||
              profile.caste.toLowerCase().contains(query.toLowerCase()) ||
              profile.religion.toLowerCase().contains(query.toLowerCase()))
          .toList();

      searchResults.value = filteredProfiles;
      isSearching.value = false;
    });
  }

  void onSuggestionTap(String suggestion) {
    searchController.text = suggestion;
    searchQuery.value = suggestion;
    _addToRecentSearches(suggestion);
    _performSearch(suggestion);
  }

  void onRecentSearchTap(String search) {
    searchController.text = search;
    searchQuery.value = search;
    _performSearch(search);
  }

  void _addToRecentSearches(String search) {
    if (!recentSearches.contains(search)) {
      recentSearches.insert(0, search);
      if (recentSearches.length > 5) {
        recentSearches.removeLast();
      }
    }
  }

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    searchResults.clear();
    isShowingSuggestions.value = true;
    _generateSuggestions();
  }

  void clearRecentSearches() {
    recentSearches.clear();
  }

  void removeRecentSearch(String search) {
    recentSearches.remove(search);
  }

  void goBack() {
    Get.back();
  }
}
