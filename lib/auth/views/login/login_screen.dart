import 'package:flutter/material.dart';
import 'package:flutter_projects/core/contraints/app_images.dart';
import 'package:flutter_projects/core/helper_widget.dart';
import 'package:flutter_projects/routes/route_name.dart';
import 'package:get/get.dart';
import '../../../core/contraints/app_icons.dart';
import 'login_controller.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final controller = Get.find<LoginController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
             spaceHeight(60),
              Center(child: Image.asset(AppImages.appLogo, height: 60)),

             spaceHeight(50),
              const Text(
                "Welcome Back",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E2A5A),
                ),
              ),

             spaceHeight(8),

              const Text(
                "Log in to continue your insurance journey",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),

             spaceHeight(40),

              customTextField(
                label: 'Email or Mobile Number',
                controller: controller.mobileController,
                icon: Icons.phone,
                hintText: "Enter email or mobile number",
              ),

             spaceHeight(30),

              customButton(
                buttonName: 'Login',
                onTap: () => controller.navigateTo(RouteNames.bottomNavigationScreen),
              ),

             spaceHeight(15),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    backgroundColor: const Color(0xFFE9EDF5),
                    side: BorderSide.none,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    controller.navigateTo(RouteNames.singUpScreen);
                  },
                  child: const Text(
                    "Create Account",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1E2A5A),
                    ),
                  ),
                ),
              ),

             spaceHeight(30),
              Row(
                children: [
                  Expanded(child: Divider(color: Colors.grey.shade300)),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      "OR",
                      style: TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Expanded(child: Divider(color: Colors.grey.shade300)),
                ],
              ),

             spaceHeight(30),

              GestureDetector(
                onTap: controller.continueWithGoogle,
                child: Container(
                  height: 55,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children:  [
                      Image(
                        image: AssetImage(
                          AppIcons.googleIcon,
                        ),
                        height: 22,
                      ),
                      spaceWidth(10),
                      Text(
                        "Continue with Google",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1E2A5A),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
             spaceHeight(30),
            ],
          ),
        ),
      ),
    );
  }
}
