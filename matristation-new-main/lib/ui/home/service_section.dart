import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/ui/home/service/service_list_screen.dart';
import '../../controller/home_controller.dart';

class ServicesSection extends StatelessWidget {
  final HomeController controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Add Your Service Section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(1),
              border: Border.all(color: Colors.grey[300]!),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  spreadRadius: 1,
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: const TextSpan(
                        style: TextStyle(
                          color: Color.fromRGBO(
                              0, 106, 129, 1), // Common color for all text
                        ),
                        children: [
                          TextSpan(
                            text: "A",
                            style: TextStyle(
                                fontSize: 25), // 'A' with font size 30
                          ),
                          TextSpan(
                            text: "DD ",
                            style: TextStyle(
                                fontSize:
                                    15), // Remaining characters with font size 20
                          ),
                          TextSpan(
                            text: "Y",
                            style: TextStyle(
                                fontSize: 25), // 'Y' with font size 30
                          ),
                          TextSpan(
                            text: "OUR ",
                            style: TextStyle(
                                fontSize:
                                    15), // Remaining characters with font size 20
                          ),
                          TextSpan(
                            text: "S",
                            style: TextStyle(
                                fontSize: 25), // 'S' with font size 30
                          ),
                          TextSpan(
                            text: "ERVICES",
                            style: TextStyle(
                                fontSize:
                                    15), // Remaining characters with font size 20
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                InkWell(
                  onTap: () {
                    Get.to(() => ServiceListScreen());
                  },
                  child: Container(
                    height: 25,
                    width: 170,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      border: Border.all(width: 1, color: Colors.grey),
                      color: Colors.white,
                    ),
                    child: const Center(
                      child: Text(
                        'Only Service Provider',
                        style: TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.w400,
                            fontSize: 12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 24),

          // Our Services Section
          const Text(
            'Our Services',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 16),

          Container(
            height: 100,
            color: Colors.grey[300],
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Obx(() => ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.services.length,
                  itemBuilder: (context, index) {
                    final service = controller.services[index];
                    return InkWell(
                      onTap: () => controller.onServiceTap(service),
                      child: Container(
                        color: Colors.white,
                        width: 80,
                        margin: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 10),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  service.image,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Icon(Icons.star,
                                        color: Colors.green);
                                  },
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              service.title,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w400,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                )),
          ),
        ],
      ),
    );
  }
}
