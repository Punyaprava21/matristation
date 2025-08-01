// lib/views/refer_earn_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:matri_station/controller/referral_controller.dart';
import 'package:matri_station/ui/referearn/howitworks.dart';
import 'package:matri_station/widget/custom_app_bar_other_page.dart';


class ReferEarnScreen extends StatelessWidget {
  const ReferEarnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ReferralController controller = Get.put(ReferralController());

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: const CustomAppBarWidget(title: 'Refer and Earn'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              Icons.card_giftcard_outlined,
              size: 70,
              color: Colors.green[500],
            ),
            const SizedBox(height: 20),
            Text(
              'Invite Friends, Earn Rewards!',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              'Share your unique referral code with friends and get amazing rewards when they join!',
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            // Referral Code Section
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    'Your Referral Code:',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Obx(
                    () => Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 15, vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey[300]!),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              controller.referral.value.referralCode,
                              style: GoogleFonts.poppins(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Colors.green[700],
                                letterSpacing: 1.5,
                              ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.copy,
                                size: 18, color: Color(0xFF4CAF50)),
                            onPressed: controller.copyReferralCode,
                            tooltip: 'Copy Code',
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: controller.shareReferralCode,
                      icon: const Icon(Icons.share, color: Colors.white),
                      label: Text(
                        'Share Your Code',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4CAF50),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 3,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            // How It Works Section
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'How It Works:',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 15),
            const HowItWorksStep(
              step: 1,
              title: 'Share Your Code',
              description:
                  'Send your unique referral code to your friends and family.',
              icon: Icons.person_add_alt_1_outlined,
            ),
            const HowItWorksStep(
              step: 2,
              title: 'Friend Joins',
              description:
                  'Your friend signs up for Matristation using your referral code.',
              icon: Icons.app_registration_outlined,
            ),
            const HowItWorksStep(
              step: 3,
              title: 'Earn Rewards',
              description:
                  'You both get exciting rewards once your friend completes their first action!',
              icon: Icons.emoji_events_outlined,
            ),
            const SizedBox(height: 20),
            Text(
              'Terms and conditions apply.',
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
