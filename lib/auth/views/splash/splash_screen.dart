import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:flutter_projects/auth/views/splash/splash_controller.dart';
import 'package:flutter_projects/core/contraints/app_images.dart';
import 'package:get/get.dart';

import '../../../core/helper_widget.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});
  final controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf4f6fb),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo Card with Shadow
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 20,
                    spreadRadius: 2,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Image.asset(
                AppImages.appLogo,
                height: 80,
                fit: BoxFit.contain,
              ),
            ),

           spaceHeight(30),

            // Text
            const Text(
              'Compare, Buy & Manage\nInsurance Easily',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF2E5AAC),
                fontSize: 24,
                fontWeight: FontWeight.w600,
              ),
            ),

           spaceHeight(30),
            dotIndicator(activeIndex: controller.currentDot.value )
          ],
        ),
      ),
    );
  }

  Widget dotIndicator({required int activeIndex}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        final isActive = index == activeIndex;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 6),
          width: isActive ? 10 : 8,
          height: isActive ? 10 : 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive
                ? const Color(0xFF2E5AAC)
                : const Color(0xFF2E5AAC).withOpacity(0.3),
          ),
        );
      }),
    );
  }

}
