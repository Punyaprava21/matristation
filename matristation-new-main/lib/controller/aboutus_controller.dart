import 'package:get/get.dart';

class AboutUsController extends GetxController {
  final teamMembers = <TeamMember>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Sample team data (replace with actual data from API or storage)
    teamMembers.assignAll([
      TeamMember(name: 'Sarah Johnson', role: 'Founder & CEO'),
      TeamMember(name: 'Michael Lee', role: 'Lead Developer'),
      TeamMember(name: 'Priya Sharma', role: 'UX Designer'),
      TeamMember(name: 'David Brown', role: 'Customer Success Manager'),
    ]);
  }
}

class TeamMember {
  final String name;
  final String role;

  TeamMember({required this.name, required this.role});
}