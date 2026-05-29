import 'package:base_module/base/base_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class BuyController extends BaseController {
  final nameController = TextEditingController();
  final dobController = TextEditingController();
  final numberController = TextEditingController();
  final emailController = TextEditingController();

  final nomineeNameController = TextEditingController();
  final nomineeDOBController = TextEditingController();

  RxString relationController = ''.obs;
  RxInt selectIndex = 1.obs;

  RxInt selectedMember = 1.obs;

  void selectMember(int value) {
    selectedMember.value = value;
  }

  void pickDate() async {
    DateTime? picked = await showDatePicker(
      context: Get.context!,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      String formattedDate = DateFormat('dd / MMM / yyyy').format(picked);
      dobController.text = formattedDate;
    }
  }

  void nextStep() {
    if (selectIndex.value < 3) {
      selectIndex.value++;
    }
  }

  void previousStep() {
    if (selectIndex.value > 1) {
      selectIndex.value--;
    }
  }

  bool isCompleted(int step) {
    return selectIndex.value > step;
  }

  bool isActive(int step) {
    return selectIndex.value == step;
  }
}
