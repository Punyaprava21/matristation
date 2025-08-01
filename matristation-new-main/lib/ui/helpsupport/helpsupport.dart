import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/helpsupport_controller.dart';

class HelpSupportWidget extends StatelessWidget {
  const HelpSupportWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final HelpSupportController controller = Get.find<HelpSupportController>();

    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        const Text(
          'How Can We Help You?',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 16),
        _buildExpandableSection(
          title: 'tests',
          isExpanded: controller.isTestsExpanded,
          onTap: controller.toggleTests,
        ),
        _buildExpandableSection(
          title: 'Profile',
          isExpanded: controller.isProfileExpanded,
          onTap: controller.toggleProfile,
        ),
        _buildExpandableSection(
          title: 'Registration',
          isExpanded: controller.isRegistrationExpanded,
          onTap: controller.toggleRegistration,
        ),
      ],
    );
  }

  Widget _buildExpandableSection({
    required String title,
    required RxBool isExpanded,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      color: Colors.white,
      child: ListTile(
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        trailing: Icon(
          isExpanded.value ? Icons.expand_less : Icons.expand_more,
          color: Colors.grey,
        ),
        onTap: onTap,
      ),
    );
  }
}
