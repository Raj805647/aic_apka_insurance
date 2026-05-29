import 'package:base_module/base/base_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';


class SignUpController extends BaseController {
  final nameController = TextEditingController();
  final dobController = TextEditingController();
  final mobileController = TextEditingController();
  final emailController = TextEditingController();
  final addressController = TextEditingController();

  var selectedGender = "".obs;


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


  void signup() {
    print("Name: ${nameController.text}");
    print("DOB: ${dobController.text}");
    print("Gender: ${selectedGender.value}");
  }
}
