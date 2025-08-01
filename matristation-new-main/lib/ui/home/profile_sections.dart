import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/home_controller.dart';
import '../../widget/profile_card_widget.dart';

class ProfileSections extends StatelessWidget {
  final HomeController controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildProfileSection(
          'Preferred Profiles',
          controller.preferredProfiles,
          showViewToggle: true,
          sectionColor: Color(0xFF4CAF50),
        ),
        _buildProfileSection(
          'High Profiles',
          controller.highProfiles,
          showViewToggle: true,
          sectionColor: Color(0xFF4CAF50),
        ),
        _buildProfileSection(
          'Most Viewed',
          controller.mostViewedProfiles,
          showViewToggle: true,
          sectionColor: Color(0xFF4CAF50),
        ),
      ],
    );
  }

  Widget _buildProfileSection(
      String title,
      RxList<UserProfile> profiles, {
        bool showViewToggle = false,
        required Color sectionColor,
      }) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
      child: Column(
        children: [
          // Section Header
          Row(
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                  color: Colors.black87,
                ),
              ),
              SizedBox(width: 5,),
              if (showViewToggle)
                Row(
                  children: [
                    Obx(() => GestureDetector(
                      onTap: () => controller.isGridView.value = true,
                      child: Icon(
                        Icons.grid_view_rounded,
                        color: controller.isGridView.value
                            ? Colors.black
                            : Colors.grey[600],
                        size: 18,
                      ),
                    )),
                    Obx(() => GestureDetector(
                      onTap: () => controller.isGridView.value = false,
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: !controller.isGridView.value
                              ? sectionColor
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Icon(
                          Icons.view_list_rounded,
                          color: !controller.isGridView.value
                              ? Colors.white
                              : Colors.grey[600],
                          size: 18,
                        ),
                      ),
                    )),
                  ],
                ),
            ],
          ),
          // Profile Content
          Obx(() => controller.isGridView.value
              ? _buildGridView(profiles, sectionColor)
              : _buildListView(profiles, sectionColor)),
        ],
      ),
    );
  }


  Widget _buildGridView(RxList<UserProfile> profiles, Color sectionColor) {
    return GridView.builder(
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
        return ProfileCard(
          profile: profiles[index],
          sectionColor: sectionColor,
          isGridView: true,
        );
      },
    );
  }

  Widget _buildListView(RxList<UserProfile> profiles, Color sectionColor) {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: profiles.length,
      itemBuilder: (context, index) {
        return ProfileCard(
          profile: profiles[index],
          sectionColor: sectionColor,
          isGridView: false,
        );
      },
    );
  }
}
