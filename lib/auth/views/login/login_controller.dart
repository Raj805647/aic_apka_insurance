import 'package:base_module/base/base_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends BaseController {
  // Toggle between mobile/email
  var isMobile = true.obs;

  // Text controllers
  final mobileController = TextEditingController();
  final emailController = TextEditingController();

  void toggleLoginMethod(bool mobileSelected) {
    isMobile.value = mobileSelected;
  }

  void continueWithGoogle() {
    // Google Sign-In logic
    Get.snackbar("Google Sign-In", "Google sign-in tapped");
  }
}