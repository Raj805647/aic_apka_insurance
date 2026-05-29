import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:flutter_projects/core/contraints/app_icons.dart';
import 'package:flutter_projects/core/helper_widget.dart';
import 'package:flutter_projects/views/bottom_navigation/bottom_navigation_controller.dart';
import 'package:flutter_projects/views/buy/buy_screen.dart';
import 'package:flutter_projects/views/compare/compare_screen.dart';
import 'package:flutter_projects/views/my_policies/my_policies_screen.dart';
import 'package:flutter_projects/views/profile/profile_screen.dart';
import 'package:get/get.dart';

import '../home/home_screen.dart';

class BottomNavigationScreen extends StatelessWidget {
  BottomNavigationScreen({super.key});

  final controller = Get.find<BottomNavigationController>();

  final List<Widget> screens = [
    HomeScreen(),
    CompareScreen(),
    BuyScreen(),
    MyPoliciesScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: Colors.grey.shade100,
        body: Stack(
          children: [
            /// 🔹 Active Screen
            Positioned.fill(child: screens[controller.selectedIndex.value]),

            /// 🔹 Custom Floating Nav Bar
            Positioned(
              left: 0,
              right: 0,
              bottom: 10,
              child: _buildCustomNavigationBar(
                selectedIndex: controller.selectedIndex.value,
                onTap: controller.changeIndex,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildCustomNavigationBar({
  required int selectedIndex,
  required Function(int) onTap,
}) {
  return Stack(
    clipBehavior: Clip.none,
    children: [
      Container(
        height: 70,
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 25,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _navItem(AppIcons.homeIcon, "Home", 0, selectedIndex, onTap),
            _navItem(AppIcons.compareIcon, "Compare", 1, selectedIndex, onTap),
            spaceWidth(70),
            _navItem(AppIcons.policiesIcon, "Policies", 3, selectedIndex, onTap),
            _navItem(AppIcons.personIcon, "Profile", 4, selectedIndex, onTap),
          ],
        ),
      ),
      Positioned(
        top: -20, // 👈 move outside
        left: MediaQuery.of(Get.context!).size.width / 2 - 35,
        child: GestureDetector(
          onTap: () => onTap(2),
          child: Container(
            height: 65,
            width: 65,
            decoration: BoxDecoration(
              gradient: customLinearColor(),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.shopping_cart_outlined,
              color: Colors.white,
              size: 26,
            ),
          ),
        ),
      )
    ],
  );
}

Widget _navItem(
  String icon,
  String label,
  int index,
  int selectedIndex,
  Function(int) onTap,
) {
  final isSelected = selectedIndex == index;

  return GestureDetector(
    onTap: () => onTap(index),
    child: Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: isSelected ? Color(0xFFE6F9F0): Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      margin: EdgeInsets.all(8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            height: 20,width: 20,
            fit: BoxFit.cover,
            icon,
            color: isSelected ? Colors.green : Colors.black,
          ),
          spaceHeight(4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: isSelected ?  Colors.green : Colors.black,
            ),
          ),
        ],
      ),
    ),
  );
}
