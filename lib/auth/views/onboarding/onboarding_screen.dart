import 'package:flutter/material.dart';
import 'package:flutter_projects/core/helper_widget.dart';
import '../../../utils.dart';
import 'onboarding_controller.dart';
import 'package:get/get.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});

  final controller = Get.find<OnboardingController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf4f6fb),
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: controller.skip,
                child: const Text(
                  "Skip",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            Expanded(
              child: PageView.builder(
                controller: controller.pageController,
                itemCount: pages.length,
                onPageChanged: controller.onPageChanged,
                itemBuilder: (_, index) {
                  return onboardingPage(pages[index]);
                },
              ),
            ),

            Obx(
                  () => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  pages.length,
                      (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: controller.currentPage.value == index ? 30 : 6,
                    height: 6,
                    decoration: BoxDecoration(
                      gradient: controller.currentPage.value == index
                          ? customLinearColor()
                      : LinearGradient(colors:  [Colors.grey, Colors.grey], // inactive
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ),

            spaceHeight(24),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: GestureDetector(
                onTap: controller.nextPage,
                child: Container(
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: customLinearColor(),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child: Obx(
                      () => Text(
                        controller.currentPage.value == pages.length - 1
                            ? "Get Started >"
                            : "Next > ",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            spaceHeight(30),
          ],
        ),
      ),
    );
  }

  Widget onboardingPage(Map<String, dynamic> model) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // OUTER BOX
          Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: Color(0xFFd2ece6).withOpacity(0.5),
              shape: BoxShape.circle,
            ),

            child: Icon(model["icon"], size: 50, color: Colors.blueAccent),
          ),

          spaceHeight(40),

          Text(
            model["title"],
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),

          spaceHeight(16),

          Text(
            model["description"],
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, color: Colors.grey, height: 1.5),
          ),
        ],
      ),
    );
  }
}
