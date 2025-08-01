import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/alertupdate_controller.dart';

import 'package:matri_station/widget/custom_app_bar_other_page.dart';

class AlertsupdateScreen extends StatelessWidget {
  const AlertsupdateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AlertsUpdateController controller = Get.put(AlertsUpdateController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBarWidget(
        title: 'Alerts & Updates',
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildExpandableSection(
            title: 'Match Mail & Photo Match Mail',
            isExpanded: controller.isMatchMailExpanded,
            onTap: controller.toggleMatchMail,
            frequency: controller.matchMailFrequency,
            onFrequencyChanged: controller.setMatchMailFrequency,
            description:
                'Receive tailored match suggestions directly in your email',
            note:
                'if there are no new preferred matches, please send broader match suggestions',
          ),
          _buildExpandableSection(
            title: 'Premium Match Mail',
            isExpanded: controller.isPremiumMatchExpanded,
            onTap: controller.togglePremiumMatch,
            frequency: controller.premiumMatchFrequency,
            onFrequencyChanged: controller.setPremiumMatchFrequency,
            description:
                'Receive tailored premium match suggestions directly in your email',
            note:
                'if there are no new preferred premium matches, please send broader suggestions',
          ),
          _buildExpandableSection(
            title: 'Recent Visitor Email',
            isExpanded: controller.isRecentVisitorExpanded,
            onTap: controller.toggleRecentVisitor,
            frequency: controller.recentVisitorFrequency,
            onFrequencyChanged: controller.setRecentVisitorFrequency,
            description:
                'Receive notifications about recent visitors to your profile',
            note:
                'if there are no new visitors, please send broader notifications',
          ),
          _buildExpandableSection(
            title: 'Members who Shortlisted you Email',
            isExpanded: controller.isShortlistedExpanded,
            onTap: controller.toggleShortlisted,
            frequency: controller.shortlistedFrequency,
            onFrequencyChanged: controller.setShortlistedFrequency,
            description: 'Receive alerts when members shortlist your profile',
            note: 'if there are no new shortlists, please send broader alerts',
          ),
          _buildExpandableSection(
            title: 'Viewed Profile Email',
            isExpanded: controller.isViewedProfileExpanded,
            onTap: controller.toggleViewedProfile,
            frequency: controller.viewedProfileFrequency,
            onFrequencyChanged: controller.setViewedProfileFrequency,
            description: 'Receive notifications when your profile is viewed',
            note:
                'if there are no new views, please send broader notifications',
          ),
        ],
      ),
    );
  }

  Widget _buildExpandableSection({
    required String title,
    required RxBool isExpanded,
    required VoidCallback onTap,
    required RxString frequency,
    required Function(String) onFrequencyChanged,
    required String? description,
    required String? note,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      color: Colors.white,
      elevation: 2,
      child: Obx(() => Column(
            children: [
              ListTile(
                title: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                trailing: IconButton(
                  icon: Icon(
                    isExpanded.value ? Icons.remove : Icons.add,
                    color: Colors.grey,
                  ),
                  onPressed: onTap,
                ),
              ),
              if (isExpanded.value)
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (description != null)
                        Text(
                          description,
                          style: const TextStyle(
                            color: Color.fromARGB(255, 20, 142, 130),
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Checkbox(
                            value: frequency.value == 'Daily',
                            onChanged: (value) => onFrequencyChanged('Daily'),
                            activeColor: Colors.teal,
                          ),
                          const Text(
                            'Daily',
                            style: TextStyle(fontSize: 14),
                          ),
                          const SizedBox(width: 55),
                          Checkbox(
                            value: frequency.value == 'Weekly',
                            onChanged: (value) => onFrequencyChanged('Weekly'),
                            activeColor: Colors.teal,
                          ),
                          const Text(
                            'Weekly',
                            style: TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Checkbox(
                            value: frequency.value == 'Tri-weekly',
                            onChanged: (value) =>
                                onFrequencyChanged('Tri-weekly'),
                            activeColor: Colors.teal,
                          ),
                          const Text(
                            'Tri-weekly',
                            style: TextStyle(fontSize: 14),
                          ),
                          const SizedBox(width: 20),
                          Checkbox(
                            value: frequency.value == 'Unsubscribe',
                            onChanged: (value) =>
                                onFrequencyChanged('Unsubscribe'),
                            activeColor: Colors.teal,
                          ),
                          const Text(
                            'Unsubscribe',
                            style: TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                      if (note != null)
                        Row(
                          children: [
                            const Icon(
                              Icons.info,
                              color: Colors.red,
                              size: 16,
                            ),
                            const SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                note,
                                style: const TextStyle(
                                  color: Colors.red,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey,
                              minimumSize: const Size(100, 40),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text(
                              'Cancel',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              minimumSize: const Size(100, 40),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text(
                              'Submit',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
            ],
          )),
    );
  }
}
