import 'package:flutter/material.dart';
import 'package:flutter_projects/core/app_theme.dart';
import 'package:flutter_projects/core/helper_widget.dart';
import 'package:flutter_projects/views/bottom_navigation/bottom_navigation_controller.dart';
import 'package:flutter_projects/views/plan_details/plan_details_controller.dart';
import 'package:get/get.dart';

import '../../core/contraints/app_icons.dart';

class PlanDetailsScreen extends StatelessWidget {
  PlanDetailsScreen({super.key});
  final controller = Get.find<PlanDetailsController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.themeColour,
      appBar: customAppbar(isLeadingHide: true, titleName: 'Plan Details'),
      bottomNavigationBar: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(20),
        child: customButton(
          buttonName: 'Buy This Plan',
          onTap: () => Get.find<BottomNavigationController>().changeIndex(2),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              _buildDetailsCard(),
              spaceHeight(10),

              Row(
                children: [
                  _buildStatCard("98.3%", "Claim Rate", Icons.shield_outlined),
                  spaceWidth(12),
                  _buildStatCard(
                    "50K+",
                    "Happy Users",
                    Icons.verified_user_outlined,
                  ),
                  spaceWidth(12),
                  _buildStatCard("24/7", "Support", Icons.support_agent),
                ],
              ),
              spaceHeight(20),

              _buildKeyFeaturesCard(),
              spaceHeight(20),

              _buildAddOnsCard(),
              spaceHeight(20),

              _buildTermCondition(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailsCard() {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Top Section
          Row(
            children: [
              Container(
                height: 55,
                width: 55,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF2FF),
                  borderRadius: BorderRadius.circular(15),
                ),
                padding: EdgeInsets.all(15),
                child: Image.asset(AppIcons.hospitalIcon, fit: BoxFit.cover),
              ),
              spaceWidth(12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "HDFC ERGO",
                      style: TextStyle(fontSize: 8, color: Colors.grey),
                    ),
                    spaceHeight(4),
                    Text(
                      "Health Optima Plan",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E2A5A),
                      ),
                    ),
                    spaceHeight(6),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.orange, size: 16),
                        spaceWidth(4),
                        Text(
                          "4.5",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        spaceWidth(4),
                        Text(
                          "(2,456 reviews)",
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          spaceHeight(10),

          /// Premium & Coverage
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Premium", style: TextStyle(color: Colors.grey)),
                  SizedBox(height: 4),
                  Text(
                    "₹599/mo",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text("Coverage", style: TextStyle(color: Colors.grey)),
                  SizedBox(height: 4),
                  Text(
                    "₹5 Lakh",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E2A5A),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String value, String title, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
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
            CircleAvatar(
              radius: 18,
              backgroundColor: Colors.blue.withOpacity(0.1),
              child: Icon(icon, color: Colors.blue),
            ),
            spaceHeight(8),
            Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            spaceHeight(4),
            Text(
              title,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKeyFeaturesCard() {
    final features = [
      "Cashless claims at 10,000+ network hospitals",
      "No room rent limit or sub-limits",
      "Pre-existing diseases covered after 2 years",
      "Annual health check-up included",
      "Worldwide emergency coverage",
      "Free ambulance service",
    ];

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Key Features",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          spaceHeight(12),

          ...features.map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.check_circle, color: Colors.green, size: 18),
                  spaceWidth(10),
                  Expanded(
                    child: Text(
                      e,
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddOnsCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Add-ons & Riders",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          spaceHeight(14),

          _buildAddOnTile("Critical Illness Cover", "+₹199/mo"),
          spaceHeight(10),
          _buildAddOnTile("Personal Accident Cover", "+₹149/mo"),
          spaceHeight(10),
          _buildAddOnTile("Maternity Cover", "+₹299/mo"),
        ],
      ),
    );
  }

  Widget _buildAddOnTile(String title, String price) {
    return Obx(() {
      bool isSelected = controller.addOns[title] ?? false;

      return LayoutBuilder(
        builder: (context, constraints) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: constraints.maxWidth * 0.04,
              vertical: constraints.maxWidth * 0.035,
            ),
            decoration: BoxDecoration(
              gradient: isSelected ? customLinearColor() : null,
              color: isSelected ? null : Colors.grey.shade100,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 5,
                  child: Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: constraints.maxWidth * 0.035,
                      color: isSelected ? Colors.white : Colors.black87,
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    price,
                    textAlign: TextAlign.end,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: constraints.maxWidth * 0.035,
                      color: isSelected ? Colors.white : Colors.green,
                    ),
                  ),
                ),
                SizedBox(width: constraints.maxWidth * 0.02),
                Switch(
                  value: isSelected,
                  onChanged: (val) {
                    controller.toggleAddOn(title, val);
                  },
                  activeColor: Colors.white,
                  activeTrackColor: Colors.white.withOpacity(0.4),
                ),
              ],
            ),
          );
        },
      );
    });
  }

  Widget _buildTermCondition() {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: TextButton(
        onPressed: () {},
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Terms & Conditions',
              style: TextStyle(
                color: Colors.blueAccent,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            Image.asset(
              AppIcons.externalLinkIcon,
              height: 40,
              width: 40,
              fit: BoxFit.cover,
            ),
          ],
        ),
      ),
    );
  }
}
