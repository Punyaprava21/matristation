import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/ui/home/profile_stats_section_screen.dart';
import '../../controller/home_controller.dart';

class ProfileStatsSection extends StatelessWidget {
  final HomeController controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Obx(() => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(controller.profileStats.length, (index) {
            final stat = controller.profileStats[index];
            return GestureDetector(
              onTap: () {
                Get.to(() => ProfileStatsSectionScreen(label: stat.label));
              },
              child: Container(
                margin: const EdgeInsets.only(right: 12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 21,
                      backgroundColor: Colors.grey[200],
                      child: Icon(
                        stat.icon,
                        size: 20,
                        color: Colors.green,
                      ),
                    ),
                    const SizedBox(height: 4),
                    SizedBox(
                      width: 60, // fixed compact width
                      child: Text(
                        '${stat.label} (${stat.count})',
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      )),
    );
  }
}
