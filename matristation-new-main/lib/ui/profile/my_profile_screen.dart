import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/widget/custom_app_bar_other_page.dart';
import '../../controller/my_profile_controller.dart';

class MyProfileScreen extends StatelessWidget {
  final MyProfileController controller = Get.put(MyProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: CustomAppBarWidget(title: 'My Profile'),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(
            child: CircularProgressIndicator(color: Color(0xFF4CAF50)),
          );
        }

        return SingleChildScrollView(
          child:
          Obx(() => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildPhotoSlider(),
              SizedBox(height: 16),
              _buildQuickActions(),
              SizedBox(height: 16),
              _buildBasicDetails(),
              SizedBox(height: 16),
              _buildAboutSection(),
              SizedBox(height: 16),

              if (controller.showMoreProfile.value) ...[
                _buildEducationCareer(),
                SizedBox(height: 16),
                _buildFamilyDetails(),
                SizedBox(height: 16),
                _buildLocationDetails(),
                SizedBox(height: 16),
                _buildLifestyle(),
                SizedBox(height: 16),
                _buildPartnerPreferences(),
                SizedBox(height: 100),
              ],

              Center(
                child: TextButton(
                  onPressed: controller.toggleMoreProfile,
                  child: Text(controller.showMoreProfile.value ? "Show Less" : "Show More"),
                ),
              ),
            ],
          ))
        );
      }),
    );
  }


  Widget _buildPhotoSlider() {
    return Container(
      height: 300,
      child: Stack(
        children: [
          // Main photo slider
          Obx(() => PageView.builder(
            itemCount: controller.profileImages.length,
            onPageChanged: controller.changeImage,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: controller.openImageGallery,
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        spreadRadius: 2,
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(
                      controller.profileImages[index],
                      fit: BoxFit.cover,
                      width: double.infinity,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[300],
                          child: Center(
                            child: Icon(
                              Icons.person,
                              size: 80,
                              color: Colors.grey[600],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          )),

          // Photo indicators
          Positioned(
            bottom: 16,
            left: 0,
            right: 0,
            child: Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: controller.profileImages.asMap().entries.map((entry) {
                return Container(
                  width: 8,
                  height: 8,
                  margin: EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: controller.currentImageIndex.value == entry.key
                        ? Colors.white
                        : Colors.white.withOpacity(0.5),
                  ),
                );
              }).toList(),
            )),
          ),

          // Edit photo button
          Positioned(
            top: 16,
            right: 32,
            child: GestureDetector(
              onTap: controller.openImageGallery,
              child: Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(
                  Icons.camera_alt,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: _buildActionCard(
              icon: Icons.photo_library,
              subtitle: 'Edit photo',
              onTap: controller.openImageGallery,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: _buildActionCard(
              icon: Icons.email,
              subtitle: 'Edit email',
              onTap: controller.editEmail,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: _buildActionCard(
              icon: Icons.phone,
              subtitle: 'Edit phone',
              onTap: controller.editPhone,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: _buildActionCard(
              icon: Icons.stars,
              subtitle: 'View & edit',
              onTap: controller.editHoroscope,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionCard({
    required IconData icon,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Icon(
            icon,
            color: Color(0xFF4CAF50),
            size: 20,
          ),
          SizedBox(height: 8),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildAboutSection() {
    return _buildSection(
      title: 'About Me',
      icon: Icons.person_outline,
      onEdit: () => controller.editAbout,
      child: Obx(() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            controller.profile.value?.userDetails?.aboutYourself ?? '',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[700],
              height: 1.5,
            ),
          ),
        ],
      )),
    );
  }

  Widget _buildBasicDetails() {
    return Obx(() => _buildSection(
      title: 'Basic Details',
      icon: Icons.info_outline,
      child: Column(
        children: [
          _buildDetailRow('Height', controller.profile.value?.userDetails?.height ?? ''),
          _buildDetailRow('Weight', controller.profile.value?.userDetails?.weight ?? ''),
          _buildDetailRow('Marital Status', controller.profile.value?.userDetails?.maritalStatus ?? ''),
          _buildDetailRow('Mother Tongue', controller.profile.value?.userDetails?.motherTongue ?? ''),
          _buildDetailRow('Religion', controller.profile.value?.userDetails?.religion ?? ''),
          _buildDetailRow('Caste', controller.profile.value?.userDetails?.caste ?? ''),
          _buildDetailRow('Date of Birth', controller.profile.value?.userDetails?.dob ?? ''),
          _buildDetailRow('Place of Birth', controller.profile.value?.userDetails?.birthplace ?? ''),

        ],
      ),
      onEdit: () => controller.editSection('Basic Details'),
    ));
  }

  Widget _buildEducationCareer() {
    return Obx(() => _buildSection(
      title: 'Education & Career',
      icon: Icons.school_outlined,
      child: Column(
        children: [
          _buildDetailRow('Education', controller.profile.value?.userDetails?.highestQualification ?? ''),
          _buildDetailRow('Occupation', controller.profile.value?.userDetails?.designation ?? ''),
          _buildDetailRow('Employed In', controller.profile.value?.userDetails?.employedIn ?? ''),
          _buildDetailRow('Annual Income', controller.profile.value?.userDetails?.annualIncome ?? ''),
          _buildDetailRow('Organization', controller.profile.value?.userDetails?.organization ?? ''),

        ],
      ),
      onEdit: () => controller.editSection('Education & Career'),
    ));
  }

  Widget _buildFamilyDetails() {
    return Obx(() => _buildSection(
      title: 'Family Details',
      icon: Icons.family_restroom,
      child: Column(
        children: [
          _buildDetailRow('Father\'s Name ', controller.profile.value?.userDetails?.fathersName ?? ''),
          _buildDetailRow('Father\'s Occupation', controller.profile.value?.userDetails?.fathersOccupation ?? ''),
          _buildDetailRow('Mother\'s Name', controller.profile.value?.userDetails?.mothersName ?? ''),
          _buildDetailRow('Mother\'s Occupation', controller.profile.value?.userDetails?.mothersOccupation ?? ''),
          _buildDetailRow('Family Type', controller.profile.value?.userDetails?.familyType ?? ''),
          _buildDetailRow('Family Values', controller.profile.value?.userDetails?.familyValue ?? ''),
          _buildDetailRow('Family Income', controller.profile.value?.userDetails?.familyIncome ?? ''),


        ],
      ),
      onEdit: () => controller.editSection('Family Details'),
    ));
  }

  Widget _buildLocationDetails() {
    return Obx(() => _buildSection(
      title: 'Location Details',
      icon: Icons.location_on_outlined,
      child: Column(
        children: [
          _buildDetailRow('Country', controller.profile.value?.userDetails?.country ?? ''),
          _buildDetailRow('State', controller.profile.value?.userDetails?.state ?? ''),
          _buildDetailRow('City', controller.profile.value?.userDetails?.cityDistrict ?? ''),
          _buildDetailRow('Pincode', controller.profile.value?.userDetails?.pincode ?? ''),
          _buildDetailRow('Present Address', controller.profile.value?.userDetails?.presentAddressLatitude ?? ''),

        ],
      ),
      onEdit: () => controller.editSection('Location Details'),
    ));
  }

  Widget _buildLifestyle() {
    return Obx(() => _buildSection(
      title: 'Lifestyle',
      icon: Icons.abc,
      child: Column(
        children: [
          _buildDetailRow('Body Type', controller.profile.value?.userDetails?.bodyType ?? ''),
          _buildDetailRow('Complexion', controller.profile.value?.userDetails?.complexion ?? ''),
          _buildDetailRow('Eating Habit', controller.profile.value?.userDetails?.eatingHabit ?? ''),
          _buildDetailRow('Smoke Habit', controller.profile.value?.userDetails?.smokeHabit ?? ''),
          _buildDetailRow('Drink Habit', controller.profile.value?.userDetails?.drinkHabit ?? ''),
          _buildDetailRow('Hobbies / Interests', controller.profile.value?.userDetails?.hobbies ?? ''),
          _buildDetailRow('Languages Known', controller.profile.value?.userDetails?.languagesKnown ?? ''),

        ],
      ),
      onEdit: () => controller.editSection('Lifestyle'),
    ));
  }

  Widget _buildPartnerPreferences() {
    final partner = controller.profile.value?.partnerPreferences;

    return  _buildSection(
      title: 'Partner Preferences',
      icon: Icons.favorite_outline,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTitle('1. Basic Details'),
          _buildDetailRow('Age Range', '${partner?.ageFrom ?? ''} to ${partner?.ageTo ?? ''} years'),
          _buildDetailRow('Height Range', '${partner?.heightFrom ?? ''} to ${partner?.heightTo ?? ''}'),
          _buildDetailRow('Marital Status', partner?.maritalStatus ?? ''),
          _buildDetailRow('Have Children', partner?.haveChildren == true ? 'Yes' : 'No'),
          _buildDetailRow('Mother Tongue', partner?.motherTongue ?? ''),
          _buildDetailRow('Physical Status', partner?.physicalStatus ?? ''),

          _buildSectionTitle('2. Religion & Caste'),
          _buildDetailRow('Religion', partner?.religion ?? ''),
          _buildDetailRow('Caste', partner?.caste ?? ''),
          _buildDetailRow('Subcaste', partner?.subCaste ?? ''),
          _buildDetailRow('Star', partner?.nakshatra ?? ''),
          _buildDetailRow('Dosham', partner?.dosham ?? ''),

          _buildSectionTitle('3. Education & Career'),
          _buildDetailRow('Education', partner?.education ?? ''),
          _buildDetailRow('Employment Type', partner?.employmentType ?? ''),
          _buildDetailRow('Annual Income', partner?.annualIncome ?? ''),

          _buildSectionTitle('4. Location'),
          _buildDetailRow('Country', partner?.country ?? ''),
          _buildDetailRow('State', partner?.state ?? ''),
          _buildDetailRow('City/Dist Preference', partner?.cityDistrict ?? ''),

          _buildSectionTitle('5. Lifestyle & Personal Habits'),
          _buildDetailRow('Eating Habit', partner?.eatingHabit ?? ''),
          _buildDetailRow('Smoking Habit', _mapBooleanToYesNo(partner?.smokingHabit)),
          _buildDetailRow('Drinking Habit', _mapBooleanToYesNo(partner?.drinkingHabit)),
          _buildDetailRow('Lifestyle Habits', partner?.lifestyleHabit ?? ''),

          _buildSectionTitle('6. Expectation'),
          _buildDetailRow('Other Expectations', partner?.expectation ?? ''),
        ],
      ),
      onEdit: () => controller.editSection('Partner Preferences'),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Text(
        title,
        style: TextStyle(fontWeight: FontWeight.normal, fontSize: 18),
      ),
    );
  }

  String _mapBooleanToYesNo(dynamic value) {
    if (value == null) return '';
    if (value is bool) return value ? 'Yes' : 'No';
    if (value is String) return (value == '1' || value.toLowerCase() == 'yes') ? 'Yes' : 'No';
    return '';
  }



  Widget _buildSection({
    required String title,
    required IconData icon,
    required Widget child,
    VoidCallback? onEdit,
  }) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.normal,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              if (onEdit != null)
                GestureDetector(
                  onTap: onEdit,
                  child: Container(
                    padding: EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Color(0xFF4CAF50).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Icon(
                      Icons.edit,
                      color: Color(0xFF4CAF50),
                      size: 16,
                    ),
                  ),
                ),
            ],
          ),

          SizedBox(height: 8),
          Divider(height: 1,thickness: 1),
          SizedBox(height: 8),


          child,
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Colors.pinkAccent,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          SizedBox(width: 16),
          Text(
            value.isEmpty ? 'Not specified' : value,
            style: TextStyle(
              fontSize: 14,
              color: Colors.black,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}