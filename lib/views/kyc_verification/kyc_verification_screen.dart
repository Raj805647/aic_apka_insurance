import 'package:flutter/material.dart';
import 'package:flutter_projects/views/kyc_verification/kyc_verification_controller.dart';
import 'package:get/get.dart';

import '../../core/helper_widget.dart';

class KycVerificationScreen extends StatelessWidget {
  KycVerificationScreen({super.key});
  final controller = Get.find<KycVerificationController>();

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}


class SavePaymentMethodScreen extends StatelessWidget {
  SavePaymentMethodScreen({super.key});

  final controller = Get.put(SavePaymentMethodController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F6FA),
      appBar: customAppbar(
        isLeadingHide: true,
        titleName: "Saved Payment Methods",
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Obx(
                () => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// Payment List
                ...List.generate(
                  controller.paymentMethods.length,
                      (index) {
                    final item =
                    controller.paymentMethods[index];

                    return _buildPaymentTile(
                      icon: item["icon"],
                      title: item["title"],
                      onRemove: () =>
                          controller.removeMethod(index),
                    );
                  },
                ),

               spaceHeight(20),

                /// Add Button
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    height: 55,
                    width: double.infinity,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius:
                      BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.grey.shade300,
                      ),
                      color: Colors.white,
                    ),
                    child: const Text(
                      "Add Payment Method",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentTile({
    required IconData icon,
    required String title,
    required VoidCallback onRemove,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(
          horizontal: 14, vertical: 16),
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
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.blue),
          ),

         spaceWidth( 14),

          /// Title
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15,
              ),
            ),
          ),

          /// Remove
          GestureDetector(
            onTap: onRemove,
            child: const Text(
              "Remove",
              style: TextStyle(
                color: Colors.red,
                fontWeight: FontWeight.w600,
              ),
            ),
          )
        ],
      ),
    );
  }
}
