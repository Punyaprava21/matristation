import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/ignoredprofile_controller.dart';
import 'package:matri_station/widget/custom_app_bar_other_page.dart';

class IgnoredProfileScreen extends StatelessWidget {
  const IgnoredProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final IgnoredProfileController controller = Get.put(IgnoredProfileController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBarWidget(title: 'Ignore Profile'),
      body: Obx(() {
        if (controller.ignoredProfiles.isEmpty) {
          return const Center(
            child: Text(
              'No ignored profiles found',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16.0),
          itemCount: controller.ignoredProfiles.length,
          itemBuilder: (context, index) {
            final profile = controller.ignoredProfiles[index];
            return Card(
              elevation: 2,
              margin: const EdgeInsets.only(bottom: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                title: Text(
                  profile['name'],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF4CAF50),
                  ),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text('Age: ${profile['age']}',style: const TextStyle(fontSize: 13),),
                    Text('Occupation: ${profile['occupation']}',style: const TextStyle(fontSize: 13),),
                  ],
                ),
                trailing: ElevatedButton(
                  onPressed: () => controller.unignoreProfile(profile['id']),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Unignore',style: TextStyle(color: Colors.white,fontWeight: FontWeight.w500,fontSize: 16),),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}