import 'package:base_module/base/base_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_projects/routes/route_name.dart';
import 'package:get/get.dart';

class OnboardingController extends BaseController {
  final PageController pageController = PageController();

  final RxInt currentPage = 0.obs;

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void nextPage() {
    if (currentPage.value < 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      // TODO: Navigate to Login/Home
      navigateAndClearStack(RouteNames.loginScreen);}
  }

  void skip() {
    // TODO: Navigate to Login/Home
    navigateAndClearStack(RouteNames.loginScreen);
}

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
