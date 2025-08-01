import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/ui/match/caste_details_screen.dart';
import 'package:matri_station/ui/match/state_details_screen.dart';

class MatchController extends GetxController with GetSingleTickerProviderStateMixin {
  late TabController tabController;

  // Search functionality
  var searchQuery = ''.obs;
  final searchController = TextEditingController();

  // Toggle between state and caste view
  var isStateView = true.obs;

  // Hide filters on scroll
  var hideFilters = false.obs;

  // Loading state for profiles
  var isLoadingProfiles = false.obs;

  // Filter options
  final filterOptions = [
    {'name': 'All', 'icon': Icons.grid_view},
    {'name': 'New', 'icon': Icons.fiber_new},
    {'name': 'Daily', 'icon': Icons.calendar_today},
    {'name': 'My Matches', 'icon': Icons.favorite_outline},
    {'name': 'Sent', 'icon': Icons.send},
  ].obs;
  var selectedFilterIndex = 0.obs;

  // Caste filter options
  final casteOptions = ['All', 'Bania', 'Khandayat', 'Reddy', 'Kapus', 'Munn', 'Brahmin', 'Kshatriya', 'Vaishya'].obs;
  var selectedCasteIndex = 0.obs;

  // State options for tabs
  final stateOptions = [
    {'code': 'All', 'name': 'All States'},
    {'code': 'AP', 'name': 'Andhra Pradesh'},
    {'code': 'UP', 'name': 'Uttar Pradesh'},
    {'code': 'HP', 'name': 'Himachal Pradesh'},
    {'code': 'MH', 'name': 'Maharashtra'},
    {'code': 'OD', 'name': 'Odisha'},
    {'code': 'MP', 'name': 'Madhya Pradesh'},
    {'code': 'MN', 'name': 'Manipur'},
    {'code': 'GJ', 'name': 'Gujarat'},
    {'code': 'NG', 'name': 'Nagaland'},
  ].obs;

  var selectedStateIndex = 0.obs;
  var isLoading = false.obs;

  // Sample data models
  var statesList = <StateModel>[].obs;
  var castesList = <CasteModel>[].obs;
  var selectedStateId = ''.obs;
  var selectedCasteId = ''.obs;
  var selectedStateName = ''.obs;
  var selectedCasteName = ''.obs;

  // Sample profile data
  var profiles = <MatchProfile>[].obs;

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: stateOptions.length, vsync: this);
    _initializeData();
    loadProfiles();
  }

  void _initializeData() {
    // Initialize states
    statesList.value = stateOptions.map((state) => StateModel(
      id: state['code']!,
      name: state['name']!,
    )).toList();

    // Initialize castes
    castesList.value = casteOptions.map((caste) => CasteModel(
      id: caste.toLowerCase(),
      name: caste,
    )).toList();
  }

  @override
  void onClose() {
    tabController.dispose();
    searchController.dispose();
    super.onClose();
  }

  void loadProfiles({String? stateId, String? casteId}) {
    isLoading.value = true;
    isLoadingProfiles.value = true;

    // Simulate API call
    Future.delayed(Duration(seconds: 1), () {
      profiles.value = [
        MatchProfile(
          id: '1',
          name: 'Sumita Pradhan',
          age: 24,
          height: '4\' 51"',
          caste: 'Khalsa',
          religion: 'Sikhism',
          address: 'Rasulgarh S.O, ODISHA',
          education: 'Diploma courses in Engineering Ph...',
          profileImage: '/placeholder.svg?height=200&width=200',
          isVerified: true,
          matchPercentage: 41,
          isFavorite: false,
        ),
        MatchProfile(
          id: '2',
          name: 'Santoshi Khatua',
          age: 21,
          height: '4\' 50"',
          caste: 'Khalsa',
          religion: 'Sikhism',
          address: 'V S S Nagar S.O, ODISHA',
          education: 'MEd - Master of Education - Educ...',
          profileImage: '/placeholder.svg?height=200&width=200',
          isVerified: true,
          matchPercentage: 43,
          isFavorite: false,
        ),
        MatchProfile(
          id: '3',
          name: 'Priya Sharma',
          age: 26,
          height: '5\' 4"',
          caste: 'Reddy',
          religion: 'Hindu',
          address: 'Mumbai, Maharashtra',
          education: 'MBA Finance',
          profileImage: '/placeholder.svg?height=200&width=200',
          isVerified: true,
          matchPercentage: 43,
          isFavorite: false,
        ),
        MatchProfile(
          id: '4',
          name: 'Anita Patel',
          age: 24,
          height: '5\' 2"',
          caste: 'Bania',
          religion: 'Hindu',
          address: 'Ahmedabad, Gujarat',
          education: 'B.Tech IT',
          profileImage: '/placeholder.svg?height=200&width=200',
          isVerified: true,
          matchPercentage: 46,
          isFavorite: false,
        ),
        MatchProfile(
          id: '5',
          name: 'Kavita Singh',
          age: 23,
          height: '5\' 3"',
          caste: 'Kshatriya',
          religion: 'Hindu',
          address: 'Lucknow, Uttar Pradesh',
          education: 'BCA Computer Applications',
          profileImage: '/placeholder.svg?height=200&width=200',
          isVerified: false,
          matchPercentage: 38,
          isFavorite: false,
        ),
        MatchProfile(
          id: '6',
          name: 'Meera Jain',
          age: 25,
          height: '5\' 1"',
          caste: 'Vaishya',
          religion: 'Jain',
          address: 'Indore, Madhya Pradesh',
          education: 'M.Com Commerce',
          profileImage: '/placeholder.svg?height=200&width=200',
          isVerified: true,
          matchPercentage: 41,
          isFavorite: true,
        ),
      ];
      isLoading.value = false;
      isLoadingProfiles.value = false;
    });
  }

  void toggleView() {
    isStateView.value = !isStateView.value;
    selectedStateIndex.value = 0;
    selectedCasteIndex.value = 0;

    // Reinitialize tab controller
    tabController.dispose();
    if (isStateView.value) {
      tabController = TabController(length: stateOptions.length, vsync: this);
    } else {
      tabController = TabController(length: casteOptions.length, vsync: this);
    }

    loadProfilesWithFilter();
  }

  void onTabChanged(int index) {
    if (isStateView.value) {
      selectedStateIndex.value = index;
      if (index > 0) {
        // Navigate to state detail screen
        Get.to(()=>StateDetailScreen(), arguments: {
          'stateCode': stateOptions[index]['code'],
          'stateName': stateOptions[index]['name'],
        });
      }
    } else {
      selectedCasteIndex.value = index;
      if (index > 0) {
        // Navigate to caste detail screen
        Get.to(()=>CasteDetailScreen(), arguments: {
          'casteName': casteOptions[index],
        });
      }
    }
    loadProfilesWithFilter();
  }

  void selectFilter(int index) {
    selectedFilterIndex.value = index;
    loadProfilesWithFilter();
  }

  void selectCaste(int index) {
    selectedCasteIndex.value = index;
    loadProfilesWithFilter();
  }

  void onSearch(String query) {
    searchQuery.value = query;
    // Debounce search
    Future.delayed(Duration(milliseconds: 500), () {
      if (searchQuery.value == query) {
        loadProfilesWithFilter();
      }
    });
  }

  void loadProfilesWithFilter() {
    isLoadingProfiles.value = true;

    // Simulate filtering with API call
    Future.delayed(Duration(milliseconds: 800), () {
      // Apply filters here based on selectedFilterIndex, selectedCasteIndex, etc.
      loadProfiles();
    });
  }

  void onProfileTap(MatchProfile profile) {
    Get.toNamed('/profile-details', arguments: profile);
  }

  void toggleFavorite(String profileId) {
    int index = profiles.indexWhere((p) => p.id == profileId);
    if (index != -1) {
      profiles[index] = profiles[index].copyWith(
          isFavorite: !profiles[index].isFavorite
      );
      profiles.refresh();
    }
  }

  List<MatchProfile> getFilteredProfiles() {
    List<MatchProfile> filteredProfiles = profiles.toList();

    // Apply search filter
    if (searchQuery.value.isNotEmpty) {
      filteredProfiles = filteredProfiles.where((profile) =>
      profile.name.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
          profile.address.toLowerCase().contains(searchQuery.value.toLowerCase())
      ).toList();
    }

    // Apply caste filter
    if (selectedCasteIndex.value > 0) {
      String selectedCaste = casteOptions[selectedCasteIndex.value];
      filteredProfiles = filteredProfiles.where((profile) =>
          profile.caste.toLowerCase().contains(selectedCaste.toLowerCase())
      ).toList();
    }

    // Apply filter type
    String selectedFilter = filterOptions[selectedFilterIndex.value]['name'] as String;
    switch (selectedFilter) {
      case 'New':
      // Filter new profiles (simulate by ID)
        filteredProfiles = filteredProfiles.where((profile) =>
        int.parse(profile.id) % 2 == 0
        ).toList();
        break;
      case 'Daily':
      // Filter daily matches
        break;
      case 'My Matches':
        filteredProfiles = filteredProfiles.where((profile) =>
        profile.matchPercentage >= 40
        ).toList();
        break;
      case 'Sent':
      // Filter sent requests
        break;
    }

    return filteredProfiles;
  }
}

class MatchProfile {
  final String id;
  final String name;
  final int age;
  final String height;
  final String caste;
  final String religion;
  final String address;
  final String education;
  final String profileImage;
  final bool isVerified;
  final int matchPercentage;
  final bool isFavorite;

  MatchProfile({
    required this.id,
    required this.name,
    required this.age,
    required this.height,
    required this.caste,
    required this.religion,
    required this.address,
    required this.education,
    required this.profileImage,
    required this.isVerified,
    required this.matchPercentage,
    required this.isFavorite,
  });

  MatchProfile copyWith({
    String? id,
    String? name,
    int? age,
    String? height,
    String? caste,
    String? religion,
    String? address,
    String? education,
    String? profileImage,
    bool? isVerified,
    int? matchPercentage,
    bool? isFavorite,
  }) {
    return MatchProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      age: age ?? this.age,
      height: height ?? this.height,
      caste: caste ?? this.caste,
      religion: religion ?? this.religion,
      address: address ?? this.address,
      education: education ?? this.education,
      profileImage: profileImage ?? this.profileImage,
      isVerified: isVerified ?? this.isVerified,
      matchPercentage: matchPercentage ?? this.matchPercentage,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

class StateModel {
  final String id;
  final String name;

  StateModel({required this.id, required this.name});
}

class CasteModel {
  final String id;
  final String name;

  CasteModel({required this.id, required this.name});
}