import 'package:flutter/material.dart';
import 'package:flutter_projects/views/payment_waiting_receipt/payment_waiting_receipt_controller.dart';
import 'package:get/get.dart';

import '../../core/helper_widget.dart';
import '../../routes/route_name.dart';

class PaymentWaitingReceiptScreen extends StatefulWidget {
  const PaymentWaitingReceiptScreen({super.key});

  @override
  State<PaymentWaitingReceiptScreen> createState() =>
      _PaymentWaitingReceiptScreenState();
}

class _PaymentWaitingReceiptScreenState
    extends State<PaymentWaitingReceiptScreen> {
  final controller = Get.find<PaymentWaitingReceiptController>();

  @override
  void initState() {
    // TODO: implement initState
    Future.delayed(const Duration(seconds: 3), () {
      controller.navigateAndClearStack(RouteNames.paymentPolicyIssueScreen);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.5, end: 1),
              duration: const Duration(milliseconds: 800),
              curve: Curves.elasticOut,
              builder: (context, value, child) {
                return Transform.scale(scale: value, child: child);
              },
              child: Container(
                height: 90,
                width: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: customLinearColor(),
                ),
                child: const Icon(
                  Icons.check_circle_outline,
                  color: Colors.white,
                  size: 45,
                ),
              ),
            ),

           spaceHeight(25),

            const Text(
              "Payment Successful!",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

           spaceHeight(8),

            Text(
              "Processing your policy...",
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }
}

class PaymentPolicyIssueScreen extends StatelessWidget {
  PaymentPolicyIssueScreen({super.key});

  final controller = Get.find<PaymentWaitingReceiptController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Spacer(),

              /// ✅ SUCCESS ICON
              _buildSuccessIcon(),

              spaceHeight(25),

              /// TITLE
              const Text(
                "Policy Issued!",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              spaceHeight(8),

              Text(
                "Your insurance policy has been successfully issued",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade600),
              ),

              spaceHeight(30),

              /// POLICY CARD
              _buildPolicyCard(),

              spaceHeight(25),

              /// DOWNLOAD BUTTON
              _buildDownloadButton(),

              spaceHeight(16),
              GestureDetector(
                onTap: () {
                  controller.navigateAndClearStack(RouteNames.bottomNavigationScreen);
                },
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.description_outlined, size: 18),
                    SizedBox(width: 6),
                    Text(
                      "View My Policies",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSuccessIcon() {
    return Container(
      height: 90,
      width: 90,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [Color(0xFF00C853), Color(0xFF2962FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Center(
        child: Icon(Icons.check_circle_outline, color: Colors.white, size: 45),
      ),
    );
  }

  Widget _buildPolicyCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Policy Number
          const Center(
            child: Text("Policy Number", style: TextStyle(color: Colors.grey)),
          ),
          spaceHeight(10),

          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                "POL-2026-45892",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            ),
          ),

          spaceHeight(20),

          _infoRow("Plan Name", "Health Optima"),
          spaceHeight(8),
          _infoRow("Coverage", "₹5 Lakh"),
          spaceHeight(8),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text("Premium"),
              Text(
                "₹707/mo",
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const Divider(height: 25),

          const Center(
            child: Text(
              "Valid from 02 Feb 2026 to 01 Feb 2027",
              style: TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildDownloadButton() {
    return Container(
      width: double.infinity,
      height: 55,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF00C853), Color(0xFF2962FF)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      child: ElevatedButton.icon(
        onPressed: () {},
        icon: const Icon(Icons.download, color: Colors.white),
        label: const Text(
          "Download Policy",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}
