import 'package:flutter/material.dart';
import 'package:flutter_projects/core/app_theme.dart';
import 'package:flutter_projects/core/helper_widget.dart';
import 'package:flutter_projects/routes/route_name.dart';
import 'package:flutter_projects/views/payment_method/payment_method_controller.dart';
import 'package:get/get.dart';

class PaymentMethodScreen extends StatelessWidget {
  PaymentMethodScreen({super.key});

  final controller = Get.find<PaymentMethodController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.themeColour,
      appBar: customAppbar(isLeadingHide: true, titleName: 'Secure Payment'),
      bottomNavigationBar: Container(
        color: Colors.white,
        padding: EdgeInsets.all(20),
        child: customButton(
          buttonName: 'Pay 707 Now',
          onTap: () =>
              controller.navigateTo(RouteNames.paymentWaitingReceiptScreen),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPaymentSummary(),
            spaceHeight(20),

            _buildPaymentMethodCard(),
            spaceHeight(20),

            Center(
              child: Text(
                "🔒 Secured by 256-bit SSL encryption",
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentSummary() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Payment Summary",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
         spaceHeight(14),

          _summaryRow("Base Premium", "₹${controller.basePremium.toInt()}"),
         spaceHeight(8),
          _summaryRow("GST (18%)", "₹${controller.gst.toInt()}"),

          const Divider(height: 24),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Total Amount",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                "₹${controller.totalAmount.toInt()}",
                style: const TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(color: Colors.grey.shade600)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildPaymentMethodCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Payment Method",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
         spaceHeight(16),

          /// GRID
          Obx(
            () => GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 2.3,
              children: [
                _buildMethodTile("UPI", Icons.phone_android),
                _buildMethodTile("Card", Icons.credit_card),
                _buildMethodTile("Net Banking", Icons.account_balance),
                _buildMethodTile("Wallet", Icons.account_balance_wallet),
              ],
            ),
          ),

         spaceHeight(16),

          /// UPI FIELD
          Obx(() {
            if (controller.selectedMethod.value == "UPI") {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("UPI ID"),
                 spaceHeight(8),
                  TextField(
                    decoration: InputDecoration(
                      hintText: "yourname@upi",
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ],
              );
            }
            return const SizedBox();
          }),
        ],
      ),
    );
  }

  Widget _buildMethodTile(String title, IconData icon) {
    final isSelected = controller.selectedMethod.value == title;

    return GestureDetector(
      onTap: () => controller.selectMethod(title),
      child: Container(
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.blue.withOpacity(0.1)
              : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isSelected ? Colors.blue : Colors.grey.shade600),
           spaceHeight(6),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.blue : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 12,
          offset: const Offset(0, 6),
        ),
      ],
    );
  }
}
