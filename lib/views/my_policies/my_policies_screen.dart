import 'package:flutter/material.dart';
import 'package:flutter_projects/routes/route_name.dart';
import 'package:flutter_projects/views/my_policies/my_policies_controller.dart';
import 'package:get/get.dart';

import '../../core/app_theme.dart';
import '../../core/helper_widget.dart';

class MyPoliciesScreen extends StatelessWidget {
  MyPoliciesScreen({super.key});
  final controller = Get.put(MyPoliciesController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.themeColour,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(gradient: customLinearColor()),
        ),
        title: const Text(
          'Buy Insurance',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ListView.builder(
              shrinkWrap: true,
              itemCount: 10,
              padding: EdgeInsets.all(20),
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) => _buildPoliciesCard(),
            ),
            spaceHeight(80),
          ],
        ),
      ),
    );
  }
  Widget _buildPoliciesCard() {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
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

            /// 🔹 Top Row
            Row(
              children: [
                /// Heart Icon Box
                Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFDECEC),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Icon(
                    Icons.favorite_border,
                    color: Colors.red,
                  ),
                ),

                spaceWidth(12),

                /// Title + Company
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Health Optima Plan",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1E2A5A),
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "HDFC ERGO",
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),

                /// Active Badge
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE6F7EE),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "Active",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.green,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),

            spaceHeight(18),

            /// 🔹 Policy Number + Coverage Box
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 15, vertical: 15),
              decoration: BoxDecoration(
                color: const Color(0xFFF3F6FB),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
                children: const [
                  Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Policy Number",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "POL-2026-45892",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1E2A5A),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.end,
                    children: [
                      Text(
                        "Coverage",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "₹5 Lakh",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppTheme.secondaryColour,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            spaceHeight(18),

            /// 🔹 Valid Till + Buttons
            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Valid Till",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "01 Feb 2027",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1E2A5A),
                      ),
                    ),
                  ],
                ),

                /// Renew Button
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    gradient: customLinearColor(),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.refresh,
                          color: Colors.white, size: 16),
                      SizedBox(width: 6),
                      Text(
                        "Renew",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),

                /// Claim Text
                TextButton(
                  onPressed: ()=> controller.navigateTo(RouteNames.claimPolicyScreen),
                  child: const Text(
                    "Claim",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.blue,
                    ),
                  ),
                ),
              ],
            ),

            spaceHeight(18),

            /// 🔹 View Details
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                  vertical: 15),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFF3F6FB),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Row(
                mainAxisAlignment:
                MainAxisAlignment.center,
                children: [
                  Icon(Icons.description_outlined,
                      size: 18, color: Colors.blue),
                  SizedBox(width: 8),
                  Text(
                    "View Details",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.blue,
                    ),
                  ),
                  SizedBox(width: 5),
                  Icon(Icons.arrow_forward_ios,
                      size: 14, color: Colors.blue),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
