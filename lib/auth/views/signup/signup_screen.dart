import 'package:flutter/material.dart';
import 'package:flutter_projects/auth/views/signup/signup_controller.dart';
import 'package:flutter_projects/core/app_theme.dart';
import 'package:flutter_projects/routes/route_name.dart';
import 'package:get/get.dart';

import '../../../core/helper_widget.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  final controller = Get.find<SignUpController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppTheme.themeColour,
      bottomNavigationBar: _buildSubmitButton(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildTextTitle(),
              spaceHeight(20),
              _buildFieldForm(),
              spaceHeight(20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Complete Your Profile',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        spaceHeight(12),
        Text(
          'We need a few more details to issue your insurance policy.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w400,
            color: Colors.grey[600],
            height: 1.4,
          ),
        ),
      ],
    );
  }

  Widget _buildFieldForm() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          customTextField(
            label: "Full Name",
            hintText: "Enter your full name",
            icon: Icons.person_outline,
            controller: controller.nameController,
          ),
          spaceHeight(10),

          customTextField(
            label: "Date of Birth",
            hintText: "dd/mm/yyyy",
            icon: Icons.calendar_today_outlined,
            controller: controller.dobController,
            isReadOnly: true,
            onTap: controller.pickDate,
          ),
          spaceHeight(10),

          genderSelection(),
          spaceHeight(10),

          customTextField(
            label: "Mobile Number",
            hintText: "Enter your mobile number",
            icon: Icons.phone_outlined,
            controller: controller.mobileController,
            maxLength: 10,
            keyboardType: TextInputType.phone,
            onChanged: (value) {
              if (value.length == 10) {
                FocusScope.of(Get.context!).unfocus();
              }
            },
          ),
          spaceHeight(10),

          customTextField(
            label: "Email Address",
            hintText: "Enter your email address",
            icon: Icons.email_outlined,
            controller: controller.emailController,
            keyboardType: TextInputType.emailAddress,
          ),
          spaceHeight(10),

          customTextField(
            label: "Address",
            maxLines: 3,
            hintText: "Enter your complete address",
            icon: Icons.location_on_outlined,
            controller: controller.addressController,
          ),
        ],
      ),
    );
  }

  Widget _buildSubmitButton() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: customButton(
        buttonName: 'Continue',
        onTap: () => controller.navigateTo(RouteNames.bottomNavigationScreen),
      ),
    );
  }

  Widget genderSelection() {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Gender',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1E2A5A),
            ),
          ),
          spaceHeight(10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: ["Male", "Female", "Other"].map((gender) {
              final isSelected = controller.selectedGender.value == gender;
              return Expanded(
                child: GestureDetector(
                  onTap: () => controller.selectedGender.value = gender,
                  child: Container(
                    height: 48,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      gradient: isSelected
                          ? customLinearColor()
                          : LinearGradient(
                              colors: [Color(0xFFF4F6FB), Color(0xFFF4F6FB)],
                            ),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Center(
                      child: Text(
                        gender,
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.grey,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      );
    });
  }
}

/*Widget customTextField({
  required String label,
  required String hintText,
  IconData? icon,
  TextEditingController? controller,
  TextInputType keyboardType = TextInputType.text,
  bool readOnly = false,
  VoidCallback? onTap,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Color(0xFF1E2A5A),
        ),
      ),
     spaceHeight(10),
      TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        readOnly: readOnly,
        onTap: onTap,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: Colors.grey.shade400),
          prefixIcon: icon != null ? Icon(icon, color: Color(0xFF2962FF)) : null,
          filled: true,
          fillColor: const Color(0xFFF4F6FB),
          contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    ],
  );
}*/
