import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/my_profile_controller.dart';
import '../../controller/profile_controller.dart';

class ProfileHeader extends StatelessWidget {
  final ProfileController controller = Get.find<ProfileController>();
  final MyProfileController myProfilecontroller = Get.put(MyProfileController());

  @override
  Widget build(BuildContext context) {
    return
      Stack(
        clipBehavior: Clip.none,
        children: [
          // Header Image
          Container(
            height: 180,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              image: DecorationImage(
                image: NetworkImage(
                    'assets/images/img_7.png'),
                fit: BoxFit.fitWidth,
                alignment: Alignment.topCenter,
              ),
            ),
          ),

          // Profile Card
          Container(
            width: MediaQuery.of(context).size.width,
            margin: const EdgeInsets.only(top: 150),
            child: Card(
              elevation: 4,
              margin: const EdgeInsets.symmetric(horizontal: 15),
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name and Edit Icon
                    Row(
                      children: [
                        Text(
                          "John Doe",
                          style: TextStyle(
                            color: Color.fromRGBO(0, 88, 132, 1),
                            fontSize: 20,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                        const SizedBox(width: 110),
                        Icon(
                          Icons.edit_calendar_outlined,
                          size: 15,
                          color: Color.fromRGBO(0, 106, 129, 1),
                        )
                      ],
                    ),

                    const SizedBox(height: 5),

                    // Member ID, Occupation, Views
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 5),
                          child: RichText(
                            text: TextSpan(
                              text: 'Member Id : ',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 15),
                              children: [
                                TextSpan(
                                  text: 'MID12345',
                                  style: TextStyle(color: Colors.black),
                                ),
                              ],
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Text(
                          'Engineer',
                          style: TextStyle(color: Colors.black),
                        ),
                        const SizedBox(width: 5),
                        Icon(
                          Icons.visibility,
                          color: Color.fromRGBO(33, 121, 141, 1),
                          size: 20,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          '120',
                          style: TextStyle(color: Colors.black),
                        ),
                      ],
                    ),

                    const SizedBox(height: 5),

                    // Age and Plan
                    Text('29 years', style: TextStyle(fontSize: 14)),
                    const SizedBox(height: 4),
                    Text(
                      'You are a Premium User',
                      style: TextStyle(fontSize: 13, color: Colors.green),
                    ),

                    const SizedBox(height: 8),

                    // Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            margin: const EdgeInsets.only(top: 1),
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: Color.fromRGBO(0, 106, 129, 1),
                            ),
                            child: Text(
                              'Upgrade Plan',
                              style: TextStyle(
                                  color: Colors.white, fontSize: 10),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            margin: const EdgeInsets.only(top: 1),
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: Color.fromRGBO(0, 106, 129, 1),
                            ),
                            child: Text(
                              'Change Password',
                              style: TextStyle(
                                  color: Colors.white, fontSize: 10),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      );  }

  Widget _buildNameSection() {
    return Obx(() {
      final userData = myProfilecontroller.profile.value?.userDetails;

      return Row(
        children: [
          Expanded(
            child: Text(
              userData?.fullName ?? 'Suresh Raina',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2D3748),
                letterSpacing: -0.3,
              ),
            ),
          ),
          SizedBox(width: 8),
          Container(
            padding: EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: Color(0xFF3182CE),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.verified,
              color: Colors.white,
              size: 18,
            ),
          ),
        ],
      );
    });
  }

  Widget _buildMemberIdSection() {
    return Obx(() {
      final userData = myProfilecontroller.profile.value?.userDetails;

      return Row(
        children: [
          Text(
            'Member Id : ',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF4A5568),
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            userData?.bodyType ?? '',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF2D3748),
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
          SizedBox(width: 12),
          Icon(
            Icons.visibility_outlined,
            color: Color(0xFF718096),
            size: 18,
          ),
          SizedBox(width: 6),
          Text(
            '0',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF4A5568),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      );
    });
  }

  Widget _buildPremiumStatus() {
    return Text(
      'You are a Premium User',
      style: TextStyle(
        fontSize: 14,
        color: Color(0xFF718096),
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () => controller.upgradePlan(),
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF319795),
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
              elevation: 0,
              shadowColor: Colors.transparent,
            ),
            child: Text(
              'Upgrade Plan',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.2,
              ),
            ),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: ElevatedButton(
            onPressed: () => _showChangePasswordDialog(),
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF319795),
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
              elevation: 0,
              shadowColor: Colors.transparent,
            ),
            child: Text(
              'Change Password',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.2,
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _showChangePasswordDialog() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Container(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Change Password',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D3748),
                ),
              ),
              SizedBox(height: 20),
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Current Password',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Color(0xFF319795)),
                  ),
                ),
              ),
              SizedBox(height: 16),
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'New Password',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Color(0xFF319795)),
                  ),
                ),
              ),
              SizedBox(height: 16),
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Confirm New Password',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Color(0xFF319795)),
                  ),
                ),
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Get.back(),
                    child: Text(
                      'Cancel',
                      style: TextStyle(
                        color: Color(0xFF718096),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: () {
                      // Handle password change
                      Get.back();
                      Get.snackbar(
                        'Success',
                        'Password changed successfully',
                        backgroundColor: Color(0xFF319795),
                        colorText: Colors.white,
                        snackPosition: SnackPosition.TOP,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF319795),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    child: Text(
                      'Update',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
