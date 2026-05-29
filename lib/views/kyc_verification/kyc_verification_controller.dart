import 'package:base_module/base/base_controller.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class KycVerificationController extends BaseController{

}
class SavePaymentMethodController extends GetxController {
  var paymentMethods = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadDummyData();
  }

  void loadDummyData() {
    paymentMethods.assignAll([
      {
        "icon": Icons.credit_card,
        "title": "Visa •••• 4242",
      },
      {
        "icon": Icons.account_balance_wallet_outlined,
        "title": "UPI: user@okaxis",
      },
    ]);
  }

  void removeMethod(int index) {
    paymentMethods.removeAt(index);
  }
}
