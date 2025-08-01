import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/ui/search/search_screen.dart';
import '../../controller/home_controller.dart';
import '../../controller/match_controller.dart';
import '../../widget/profile_card_widget.dart';



class MatchScreen extends StatelessWidget {
  final MatchController controller = Get.put(MatchController());
  final ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    // Initialize scroll listener
    WidgetsBinding.instance.addPostFrameCallback((_) {
      scrollController.addListener(() {
        if (scrollController.offset > 100) {
          controller.hideFilters.value = true;
        } else {
          controller.hideFilters.value = false;
        }
      });
    });

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Fixed AppBar with search
          _buildAppBar(),
          // Scrollable content
          Expanded(
            child: CustomScrollView(
              controller: scrollController,
              slivers: [
                // Tab Section
                SliverToBoxAdapter(
                  child: _buildTabSection(),
                ),
                // Filter Section (hideable)
                SliverToBoxAdapter(
                  child: Obx(() => AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    height: controller.hideFilters.value ? 0 : null,
                    child: controller.hideFilters.value
                        ? SizedBox.shrink()
                        : Column(
                      children: [
                        _buildFilterSection(),
                        _buildCasteSection(),
                      ],
                    ),
                  )),
                ),
                // Profile Section
                SliverToBoxAdapter(
                  child: _buildProfileSection(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(Get.context!).padding.top + 8,
        left: 16,
        right: 16,
        bottom: 8,
      ),
      color: Colors.white,
      child: GestureDetector(
        onTap: () => Get.to(() => SearchScreen()),
        child: Container(
          height: 45,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: Colors.black, width: 2),
          ),
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: Text(
                    'Search "Recently Joined"',
                    style: TextStyle(color: Colors.black54, fontSize: 16),
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(right: 4),
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.search,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabSection() {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          // Toggle button
          GestureDetector(
            onTap: controller.toggleView,
            child: Container(
              padding: EdgeInsets.all(8),
              child: Icon(
                Icons.swap_vert,
                color: Colors.black,
                size: 20,
              ),
            ),
          ),
          SizedBox(width: 8),
          // Tabs
          Expanded(
            child: Container(
              height: 40,
              child: Obx(() => ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: controller.isStateView.value
                    ? controller.stateOptions.length
                    : controller.casteOptions.length,
                itemBuilder: (context, index) {
                  bool isSelected = controller.isStateView.value
                      ? controller.selectedStateIndex.value == index
                      : controller.selectedCasteIndex.value == index;

                  String tabText = controller.isStateView.value
                      ? controller.stateOptions[index]['code']!
                      : controller.casteOptions[index];

                  return GestureDetector(
                    onTap: () => controller.onTabChanged(index),
                    child: Container(
                      margin: EdgeInsets.only(right: 16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            tabText,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: isSelected ? Colors.black : Colors.grey[600],
                            ),
                          ),
                          SizedBox(height: 4),
                          if (isSelected)
                            Container(
                              height: 2,
                              width: tabText.length * 8.0,
                              color: Colors.red,
                            ),
                        ],
                      ),
                    ),
                  );
                },
              )),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterSection() {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        height: 40,
        child: Obx(() => ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: controller.filterOptions.length,
          itemBuilder: (context, index) {
            final filter = controller.filterOptions[index];
            bool isSelected = controller.selectedFilterIndex.value == index;

            return GestureDetector(
              onTap: () => controller.selectFilter(index),
              child: Container(
                margin: EdgeInsets.only(right: 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          filter['icon'] as IconData,
                          size: 16,
                          color: isSelected ? Colors.red : Colors.grey[600],
                        ),
                        SizedBox(width: 4),
                        Text(
                          filter['name'] as String,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: isSelected ? Colors.red : Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Container(
                      height: 2,
                      width: (filter['name'] as String).length * 8.0,
                      color: isSelected ? Colors.red : Colors.transparent,
                    ),
                  ],
                ),
              ),
            );
          },
        )),
      ),
    );
  }

  Widget _buildCasteSection() {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        height: 40,
        child: Obx(() => ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: controller.casteOptions.length,
          itemBuilder: (context, index) {
            final caste = controller.casteOptions[index];
            bool isSelected = controller.selectedCasteIndex.value == index;

            return GestureDetector(
              onTap: () => controller.selectCaste(index),
              child: Container(
                margin: EdgeInsets.only(right: 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      caste,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: isSelected ? Colors.red : Colors.grey[600],
                      ),
                    ),
                    SizedBox(height: 4),
                    Container(
                      height: 2,
                      width: caste.length * 8.0,
                      color: isSelected ? Colors.red : Colors.transparent,
                    ),
                  ],
                ),
              ),
            );
          },
        )),
      ),
    );
  }

  Widget _buildProfileSection() {
    return Container(
      child: Obx(() {
        if (controller.isLoadingProfiles.value) {
          return _buildLoadingShimmer();
        }

        List<MatchProfile> filteredProfiles = controller.getFilteredProfiles();

        if (filteredProfiles.isEmpty) {
          return _buildEmptyState();
        }

        return _buildGridView(filteredProfiles);
      }),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      height: 400,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.person_search,
              size: 64,
              color: Colors.grey[400],
            ),
            SizedBox(height: 16),
            Text(
              'No profiles found',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Try adjusting your filters',
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingShimmer() {
    return Container(
      padding: EdgeInsets.all(16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.5,
          crossAxisSpacing: 2,
          mainAxisSpacing: 1,
        ),
        itemCount: 6,
        itemBuilder: (context, index) {
          return _buildShimmerCard();
        },
      ),
    );
  }

  Widget _buildShimmerCard() {
    return Container(
      margin: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Color(0xFFF5F1E8),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            spreadRadius: 0,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Shimmer Image Section
          Expanded(
            flex: 5,
            child: Container(
              width: double.infinity,
              margin: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(8),
              ),
              child: _buildShimmerEffect(),
            ),
          ),
          // Shimmer Info Section
          Expanded(
            flex: 4,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 16,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: _buildShimmerEffect(),
                  ),
                  SizedBox(height: 8),
                  Container(
                    height: 12,
                    width: 120,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: _buildShimmerEffect(),
                  ),
                  SizedBox(height: 4),
                  Container(
                    height: 12,
                    width: 100,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: _buildShimmerEffect(),
                  ),
                  SizedBox(height: 4),
                  Container(
                    height: 12,
                    width: 80,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: _buildShimmerEffect(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShimmerEffect() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment(-1.0, -0.3),
          end: Alignment(1.0, 0.3),
          colors: [
            Colors.grey[300]!,
            Colors.grey[100]!,
            Colors.grey[300]!,
          ],
          stops: [0.0, 0.5, 1.0],
        ),
      ),
    );
  }

  Widget _buildGridView(List<MatchProfile> profiles) {
    return Container(
      padding: EdgeInsets.all(16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.5,
          crossAxisSpacing: 2,
          mainAxisSpacing: 1,
        ),
        itemCount: profiles.length,
        itemBuilder: (context, index) {
          final profile = profiles[index];
          return ProfileCard(
            profile: UserProfile(
              id: profile.id,
              name: profile.name,
              age: profile.age,
              height: profile.height,
              address: profile.address,
              education: profile.education,
              image: profile.profileImage,
              caste: profile.caste,
              religion: profile.religion,
              isVerified: profile.isVerified,
              matchPercentage: profile.matchPercentage,
              isFavorite: profile.isFavorite, profession: '', isPremium: false, isOnline: true,
            ),
            sectionColor: Colors.red,
            isGridView: true,
          );
        },
      ),
    );
  }
}