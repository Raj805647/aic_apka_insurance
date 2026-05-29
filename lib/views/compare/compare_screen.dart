import 'package:flutter/material.dart';
import 'package:flutter_projects/core/app_theme.dart';
import 'package:flutter_projects/core/contraints/app_icons.dart';
import 'package:flutter_projects/core/helper_widget.dart';
import 'package:flutter_projects/routes/route_name.dart';
import 'package:flutter_projects/views/bottom_navigation/bottom_navigation_controller.dart';
import 'package:get/get.dart';

import 'compare_controller.dart';

class CompareScreen extends StatelessWidget {
  CompareScreen({super.key});
  final controller = Get.put(CompareController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.themeColour,
      appBar: customAppbar(
        isLeadingHide: false,
        titleName: 'Compare Plans'
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildFilterOption(),
              spaceHeight(15),
              _buildComparePlanList(),
              spaceHeight(80),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterOption() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.tune, color: Colors.blueAccent, size: 20),
                SizedBox(width: 6),
                Text(
                  "Filter",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1E2A5A),
                  ),
                ),
              ],
            ),
          ),
        ),
        spaceWidth(15),
        Expanded(
          child: Container(
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.swap_vert, color: Colors.blueAccent, size: 20),
                SizedBox(width: 6),
                Text(
                  "Sort",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1E2A5A),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildComparePlanList() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// 🔹 Title + Active Badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: Text(
                  "Star Health Comprehensive",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E2A5A),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  "Active",
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          const Text(
            "Star Health • Health Insurance",
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 18),

          /// 🔹 Coverage & Premium Box
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 18, vertical: 16),
            decoration: BoxDecoration(
              color: const Color(0xFFF3F6FB),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Coverage",
                      style: TextStyle(color: Colors.grey),
                    ),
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
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "Premium",
                      style: TextStyle(color: Colors.grey),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "₹9,439/year",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          /// 🔹 Policy Number
          Row(
            children: const [
              Icon(Icons.description_outlined,
                  size: 18, color: Colors.grey),
              SizedBox(width: 8),
              Text(
                "Policy No: ",
                style: TextStyle(color: Colors.grey),
              ),
              Text(
                "SH2024001234",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E2A5A),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          /// 🔹 Valid Till
          Row(
            children: const [
              Icon(Icons.calendar_today_outlined,
                  size: 18, color: Colors.grey),
              SizedBox(width: 8),
              Text(
                "Valid till: ",
                style: TextStyle(color: Colors.grey),
              ),
              Text(
                "14 Jan 2025",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E2A5A),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          /// 🔹 Buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    controller.navigateTo(RouteNames.claimPolicyScreen);
                  },
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    side: BorderSide(
                      color: Colors.grey.shade300,
                    ),
                  ),
                  child: const Text(
                    "File Claim",
                    style: TextStyle(
                      color: Color(0xFF1E2A5A),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    controller.navigateTo(RouteNames.planDetailsScreen);
                  },
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    side: BorderSide(
                      color: Colors.grey.shade300,
                    ),
                  ),
                  child: const Text(
                    "View Details",
                    style: TextStyle(
                      color: Color(0xFF1E2A5A),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _featureRow(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.green, size: 18),
          spaceWidth(8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Color(0xFF1E2A5A), fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
