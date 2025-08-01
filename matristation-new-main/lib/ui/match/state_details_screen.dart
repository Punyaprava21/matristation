import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/match_controller.dart';

class StateDetailScreen extends StatelessWidget {
  final MatchController controller = Get.find<MatchController>();
  final String stateCode = Get.arguments['stateCode'];
  final String stateName = Get.arguments['stateName'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          _buildCasteTabSection(),
          _buildFilterSection(),
          _buildCasteSection(),
          Expanded(child: _buildProfileGrid()),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: Icon(Icons.arrow_back, color: Colors.black),
        onPressed: () => Get.back(),
      ),
      title: Container(
        height: 45,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: Colors.black, width: 2),
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller.searchController,
                onChanged: controller.onSearch,
                decoration: InputDecoration(
                  hintText: 'Search in $stateName',
                  hintStyle: TextStyle(color: Colors.black54, fontSize: 16),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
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
                Icons.tune,
                color: Colors.white,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCasteTabSection() {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        height: 40,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: controller.casteOptions.length,
          itemBuilder: (context, index) {
            bool isSelected = controller.selectedCasteIndex.value == index;
            String tabText = controller.casteOptions[index];

            return GestureDetector(
              onTap: () => controller.selectCaste(index),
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
        ),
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
                    if (isSelected)
                      Container(
                        height: 2,
                        width: (filter['name'] as String).length * 8.0,
                        color: Colors.red,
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
                    if (isSelected)
                      Container(
                        height: 2,
                        width: caste.length * 8.0,
                        color: Colors.red,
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

  Widget _buildProfileGrid() {
    return Obx(() {
      if (controller.isLoading.value) {
        return Center(
          child: CircularProgressIndicator(color: Colors.red),
        );
      }

      List<MatchProfile> filteredProfiles = controller.getFilteredProfiles();

      if (filteredProfiles.isEmpty) {
        return Center(
          child: Text(
            'No profiles found in $stateName',
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
        );
      }

      return GridView.builder(
        padding: EdgeInsets.all(16),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.7,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: filteredProfiles.length,
        itemBuilder: (context, index) {
          return _buildProfileCard(filteredProfiles[index]);
        },
      );
    });
  }

  Widget _buildProfileCard(MatchProfile profile) {
    return GestureDetector(
      onTap: () => controller.onProfileTap(profile),
      child: Container(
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
            // Profile Image Section
            Expanded(
              flex: 5,
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                        ),
                        child: Image.network(
                          profile.profileImage,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage('assets/images/img_7.png'),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),

                  // Match percentage badge
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Color(0xFFFF6B9D),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            spreadRadius: 1,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          '${profile.matchPercentage}%',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Heart button
                  Positioned(
                    top: 16,
                    right: 16,
                    child: GestureDetector(
                      onTap: () => controller.toggleFavorite(profile.id),
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              spreadRadius: 1,
                              blurRadius: 4,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Icon(
                          profile.isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: Color(0xFFFF6B9D),
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Profile Info Section
            Expanded(
              flex: 4,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name with verification
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            profile.name,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (profile.isVerified)
                          Container(
                            margin: EdgeInsets.only(left: 4),
                            padding: EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: Color(0xFF1DA1F2),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.check,
                              color: Colors.white,
                              size: 12,
                            ),
                          ),
                      ],
                    ),

                    SizedBox(height: 4),

                    // Age, Height, Caste, Religion
                    Text(
                      '${profile.age} yrs ${profile.height} ${profile.caste} ${profile.religion}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.black87,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),

                    SizedBox(height: 2),

                    // Location
                    Text(
                      profile.address,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.black87,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),

                    SizedBox(height: 2),

                    // Education
                    Expanded(
                      child: Text(
                        profile.education,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
