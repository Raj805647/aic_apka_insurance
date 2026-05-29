import 'dart:async';
import 'package:base_module/base/base_controller.dart';
import 'package:flutter_projects/routes/route_name.dart';
import 'package:get/get.dart';

import '../onboarding/onboarding_screen.dart';

class SplashController extends BaseController {
  final RxInt currentDot = 0.obs;

  Timer? _dotTimer;

  void startDotAnimation() {
    // Animate dots every 400ms
    _dotTimer = Timer.periodic(
      const Duration(milliseconds: 400),
          (_) {
        currentDot.value = (currentDot.value + 1) % 3;
      },
    );

    Future.delayed(const Duration(seconds: 5), () {
      _dotTimer?.cancel();
      navigateAndClearStack(RouteNames.onboardingScreen);
/*      Get.off(
            () => OnboardingScreen(),
        transition: Transition.fade,
        duration: const Duration(milliseconds: 500),
      );*/
    });
  }

  @override
  void onInit() {
    super.onInit();
    startDotAnimation();
  }

  @override
  void onClose() {
    _dotTimer?.cancel();
    super.onClose();
  }
}
