import 'package:base_module/base/base_controller.dart';
import 'package:get/get.dart';

class PaymentMethodController extends BaseController{
  var selectedMethod = "UPI".obs;

  var basePremium = 599.0;
  var gst = 108.0;

  double get totalAmount => basePremium + gst;

  void selectMethod(String method) {
    selectedMethod.value = method;
  }
}