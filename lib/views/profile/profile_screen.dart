import 'package:flutter/material.dart';
import 'package:flutter_projects/core/app_theme.dart';
import 'package:flutter_projects/routes/route_name.dart';
import 'package:flutter_projects/views/kyc_verification/kyc_verification_screen.dart';
import 'package:flutter_projects/views/profile/profile_controller.dart';
import 'package:get/get.dart';
import '../../core/helper_widget.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F4F6),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _buildProfileCard(),
              spaceHeight(20),
              _buildAccountSection(),
              spaceHeight(20),
              _buildPaymentSection(),
              spaceHeight(20),
              _buildSupportSection(),
              spaceHeight(20),
              _buildLogoutButton(),
              spaceHeight(10),
              const Text("Version 1.0.0", style: TextStyle(color: Colors.grey)),
              spaceHeight(90),
            ],
          ),
        ),
      ),
    );
  }

  // PROFILE CARD

  Widget _buildProfileCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(30),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: customLinearColor(),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: const Text(
              "P",
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          spaceHeight(10),
          const Text(
            "Priya Sharma",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          spaceHeight(4),
          Text("priya.sharma@email.com", style: TextStyle(color: Colors.grey)),
          spaceHeight(16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStats("2", "Active Policies", AppTheme.secondaryColour),
              VerticalDivider(
                color: Colors.grey.shade300,
                thickness: 1,
                width: 30,
                indent: 10,
                endIndent: 10,
              ),
              _buildStats("₹15L", "Total Coverage", Colors.green),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStats(String value, String label, Color valueColor) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: valueColor,
          ),
        ),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }

  // ACCOUNT SECTION

  Widget _buildAccountSection() {
    return _buildSectionCard(
      title: "Account",
      children: [
        _buildListTile(
          Icons.person_outline,
          "Edit Profile",
          "Update your personal information",
          () => controller.navigateTo(RouteNames.editProfileScreen),
        ),
        Divider(),
        _buildListTile(
          Icons.verified_user_outlined,
          "KYC & Verification",
          "Complete your verification",
          () => controller.navigateTo(RouteNames.kycVerificationScreen),
        ),
      ],
    );
  }

  // PAYMENT SECTION

  Widget _buildPaymentSection() {
    return _buildSectionCard(
      title: "Payment",
      children: [
        _buildListTile(
          Icons.credit_card,
          "Saved Payment Methods",
          "2 cards saved",
          () => Get.to(SavePaymentMethodScreen()),
        ),
      ],
    );
  }


  Widget _buildSupportSection() {
    return _buildSectionCard(
      title: "Support",
      children: [
        _buildListTile(
          Icons.help_outline,
          "Help & FAQs",
          "Get answers to common questions",
          () => controller.navigateTo(RouteNames.helpFAQsScreen),
        ),
        Divider(),
        _buildListTile(Icons.language, "Language", "English", () {}),
      ],
    );
  }

  Widget _buildSectionCard({
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.grey,
          ),
        ),
        spaceHeight(10),
        Container(
          decoration: _cardDecoration(),
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildListTile(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          splashColor: Colors.blue.withOpacity(0.15),
          highlightColor: Colors.blue.withOpacity(0.05),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(
              children: [
                /// Leading Icon
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: Colors.blue, size: 20),
                ),

               spaceWidth( 14),

                /// Title & Subtitle
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      spaceHeight(4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),

                /// Arrow
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Colors.grey,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // LOGOUT BUTTON

  Widget _buildLogoutButton() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Text(
          "Logout",
          style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // COMMON DECORATION

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.1),
          blurRadius: 10,
          spreadRadius: 2,
        ),
      ],
    );
  }
}
