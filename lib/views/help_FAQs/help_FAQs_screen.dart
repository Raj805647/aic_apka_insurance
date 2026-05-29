import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/helper_widget.dart';
import 'help_FAQs_controller.dart';

class HelpFAQsScreen extends StatelessWidget {
  HelpFAQsScreen({super.key});

  final controller = Get.put(HelpFAQsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F6FA),
      appBar: customAppbar(
        isLeadingHide: true,
        titleName: "Help & Support",
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Obx(
                () => Column(
              children: List.generate(
                controller.helpItems.length,
                    (index) {
                  final item =
                  controller.helpItems[index];

                  return _buildHelpTile(
                    icon: item["icon"],
                    title: item["title"],
                    subtitle: item["subtitle"],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHelpTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [

          /// Icon
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.green),
          ),

         spaceWidth( 14),

          /// Text
          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
               spaceHeight(4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
