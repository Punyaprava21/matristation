import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matri_station/controller/aboutus_controller.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutUsContent extends StatelessWidget {
  final Color primaryColor;
  final Color accentColor;
  final Color textColor;
  final Color secondaryColor;
  final AboutUsController controller;

  const AboutUsContent({
    super.key,
    required this.primaryColor,
    required this.accentColor,
    required this.textColor,
    required this.secondaryColor,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Text(
            'About Matri Station',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: textColor,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Connecting hearts, building futures.',
            style: TextStyle(
              fontSize: 16,
              fontStyle: FontStyle.italic,
              color: textColor.withOpacity(0.7),
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(height: 24),

          // Mission Section
          _buildSectionCard(
            context,
            title: 'Our Mission',
            content:
                'At Matri Station, we are dedicated to helping individuals find their perfect match through a trusted and user-friendly platform. Our goal is to foster meaningful connections that lead to lasting relationships, built on trust, respect, and compatibility.',
          ),
          const SizedBox(height: 24),

          // Team Section
          _buildSectionCard(
            context,
            title: 'Our Team',
            content:
                'We are a passionate group of innovators, designers, and relationship experts working together to make your journey to love seamless and enjoyable. Meet some of our key members:',
            children: [
              const SizedBox(height: 12),
              Obx(
                () => Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: controller.teamMembers.map((member) {
                    return _buildTeamMemberCard(context, member);
                  }).toList(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Contact Us Section
          _buildSectionCard(
            context,
            title: 'Contact Us',
            content: 'Have questions or need support? Reach out to us!',
            children: [
              const SizedBox(height: 12),
              _buildContactItem(
                icon: Icons.email,
                text: 'support@matristation.com',
                onTap: () => _launchUrl('mailto:support@matristation.com'),
              ),
              const SizedBox(height: 12),
              _buildContactItem(
                icon: Icons.phone,
                text: '+1-800-123-4567',
                onTap: () => _launchUrl('tel:+18001234567'),
              ),
              const SizedBox(height: 12),
              _buildContactItem(
                icon: Icons.public,
                text: 'www.matristation.com',
                onTap: () => _launchUrl('https://www.matristation.com'),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Get.toNamed('/feedback'); // Navigate to FeedbackScreen
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accentColor, // Green button
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 2,
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  child: const Text(
                    'Give Feedback',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard(BuildContext context,
      {required String title,
      required String content,
      List<Widget> children = const []}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              content,
              style: TextStyle(
                fontSize: 14,
                color: textColor.withOpacity(0.8),
                letterSpacing: 0.2,
              ),
            ),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildTeamMemberCard(BuildContext context, TeamMember member) {
    return Container(
      width: (MediaQuery.of(context).size.width - 56) / 2, // Responsive width
      child: Column(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: secondaryColor.withOpacity(0.2),
            child: Text(
              member.name[0].toUpperCase(),
              style: TextStyle(
                color: secondaryColor,
                fontSize: 32,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            member.name,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
            textAlign: TextAlign.center,
          ),
          Text(
            member.role,
            style: TextStyle(
              fontSize: 14,
              color: textColor.withOpacity(0.6),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildContactItem(
      {required IconData icon,
      required String text,
      required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, color: accentColor, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 14,
                color: textColor.withOpacity(0.8),
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      Get.snackbar(
        'Error',
        'Could not launch $url',
        backgroundColor: Colors.red[400],
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
    }
  }
}
