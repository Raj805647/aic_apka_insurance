import 'package:flutter/material.dart';
import 'package:flutter_projects/routes/route_name.dart';
import 'package:flutter_projects/views/bottom_navigation/bottom_navigation_controller.dart';
import 'package:get/get.dart';
import '../../core/app_theme.dart';
import '../../core/contraints/app_icons.dart';
import '../../core/contraints/app_images.dart';
import '../../core/helper_widget.dart';
import 'home_controller.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppTheme.themeColour,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDashboard(),

              /// 🔎 Search Bar
              _buildSearchBar(),
              spaceHeight(20),

              /// 📂 Categories
              _buildInsuranceCategory(),
              spaceHeight(25),

              /// 🛡 Compare Card
              _buildQuickAction(),
              spaceHeight(20),

              /// feature plan
              _buildTalkExpert(),
              spaceHeight(80),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return customTextField(
      label: '',
      hintText: 'Search for insurance...',
      icon: Icons.search,
      controller: controller.searchController,
    );
  }

  Widget _buildQuickAction() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E2A5A),
          ),
        ),
        spaceHeight(16),

        _buildCardPlan(
          icon: Icons.trending_up_outlined,
          iconColor: Colors.blue,
          title: 'Compare Plans',
          subtitle: 'Find the best insurance for you',
          onTap: () {},
        ),
        spaceHeight(14),

        _buildCardPlan(
          icon: Icons.remove_red_eye_outlined,
          iconColor: Colors.purple,
          title: 'View My Policies',
          subtitle: 'Access your active policies',
          onTap: () {},
        ),
        spaceHeight(14),

        _buildCardPlan(
          icon: Icons.autorenew_outlined,
          iconColor: Colors.green,
          title: 'Renew Policy',
          subtitle: 'Quick and easy renewal process',
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildCardPlan({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      elevation: 2,
      shadowColor: Colors.black12,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 18,
          ),
          child: Row(
            children: [

              /// 🔹 Icon Container
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: 26,
                ),
              ),

             spaceWidth( 16),

              /// 🔹 Text Section
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1E2A5A),
                      ),
                    ),
                    spaceHeight(4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),

              /// 🔹 Arrow
              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.grey.shade400,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTalkExpert() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: customLinearColor(),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Need Help Choosing?",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 19,
              color: Colors.white,
            ),
          ),
          spaceHeight(5),
          Text(
            "Our insurance experts are here to guide you",
            style: TextStyle(
              fontSize: 14,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
          spaceHeight(8),
          SizedBox(
            width: 150,
            child: customButton(
              buttonName: 'Talk To Expert',
              color: Colors.white,
              textColor: Colors.blue,
              onTap: (){},
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInsuranceCategory() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Insurance Categories",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E2A5A),
          ),
        ),

        spaceHeight(15),

        GridView.count(
          crossAxisCount: 3,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 15,
          crossAxisSpacing: 15,
          childAspectRatio: 1.0,
          children: [
            categoryItem(
              iconBcgColor: Color(0xFFFEF0F0),
              icon: Icons.favorite_border,
              title: "Health",
              iconColor: Colors.red,
              onTap: () =>
                  Get.find<BottomNavigationController>().changeIndex(1),
            ),
            categoryItem(
              iconBcgColor: Color(0xFFF5F2FE),
              icon: Icons.shield_outlined,
              title: "Life",
              iconColor: Colors.deepPurple,
              onTap: () =>
                  Get.find<BottomNavigationController>().changeIndex(1),
            ),
            categoryItem(
              iconBcgColor: Color(0xFFEFF5FE),
              icon: Icons.directions_car_outlined,
              title: "Car",
              iconColor: Colors.blueAccent,
              onTap: () =>
                  Get.find<BottomNavigationController>().changeIndex(1),
            ),
            categoryItem(
              iconBcgColor: Color(0xFFFEF7EB),
              icon: Icons.pedal_bike_outlined,
              title: "Bike",
              iconColor: Colors.orangeAccent,
              onTap: () =>
                  Get.find<BottomNavigationController>().changeIndex(1),
            ),
            categoryItem(
              iconBcgColor: Color(0xFFEBF9F5),
              icon: Icons.flight_outlined,
              title: "Travel",
              iconColor: Colors.green,
              onTap: () =>
                  Get.find<BottomNavigationController>().changeIndex(1),
            ),
            categoryItem(
              iconBcgColor: Color(0xFFF2F2FE),
              icon: Icons.home_outlined,
              title: "Home",
              iconColor: AppTheme.secondaryColour,
              onTap: () =>
                  Get.find<BottomNavigationController>().changeIndex(1),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDashboard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: customLinearColor(),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Hello, Priya! 👋",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  spaceHeight(8),
                  const Text(
                    "Find the perfect insurance for you",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),

              GestureDetector(
                onTap: () {
                  controller.navigateTo(RouteNames.notificationScreen);
                },
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.notifications_none,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),

                    Positioned(
                      top: -2,
                      right: -2,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 18,
                          minHeight: 18,
                        ),
                        child: const Center(
                          child: Text(
                            "3",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget categoryItem({
    required IconData icon,
    required Color iconBcgColor,
    required Color iconColor,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: iconBcgColor,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor),
            ),
            spaceHeight(10),
            Text(
              title,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
