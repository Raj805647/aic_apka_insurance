import 'package:base_module/base/base_controller.dart';
import 'package:base_module/helper/helper_image_picker.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class ClaimPolicyController extends BaseController {
  final imageController = Get.put(ImagePickerController());
  final selectedPolicy = RxnString();
  final selectedClaimType = RxnString();
  final amountController = TextEditingController();
  final descriptionController = TextEditingController();
  RxBool isSubmitting = false.obs;



  @override
  void onClose() {
    amountController.dispose();
    descriptionController.dispose();
    super.onClose();
  }
}
