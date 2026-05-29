import 'package:flutter_projects/routes/route_name.dart';
import 'package:flutter_projects/views/buy/buy_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_theme.dart';
import '../../core/helper_widget.dart';

class BuyScreen extends StatelessWidget {
  BuyScreen({super.key});
  final controller = Get.put(BuyController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.themeColour,
      appBar: customAppbar(isLeadingHide: false, titleName: 'Buy Insurance'),
      body: Obx(
        () => SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildStepIcons(),
                spaceHeight(15),

                _buildFormDetails(),

                _buildNextSubmit(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStepIcons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: _buildStepItem(
            step: 1,
            icon: Icons.favorite_border_outlined,
            title: 'Insurance\nDetails',
          ),
        ),
        Expanded(
          child: _buildStepItem(
            step: 2,
            icon: Icons.person_outline,
            title: 'Profile\nDetails',
          ),
        ),
        Expanded(
          child: _buildStepItem(
            step: 3,
            icon: Icons.group_outlined,
            title: 'Nominee\nDetails',
          ),
        ),
      ],
    );
  }

  Widget _buildFormDetails() {
    if (controller.selectIndex.value == 1) {
      return _buildInsuranceForm();
    } else if (controller.selectIndex.value == 2) {
      return _buildProfileForm();
    } else {
      return _buildNomineeForm();
    }
  }

  Widget _buildStepItem({
    required int step,
    required String title,
    required IconData icon,
  }) {
    return Obx(() {
      final bool isActive = controller.isActive(step);
      final bool isCompleted = controller.isCompleted(step);

      return Column(
        children: [
          Container(
            height: 55,
            width: 55,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: (isActive || isCompleted)
                  ? customLinearColor()
                  : LinearGradient(
                      colors: [Colors.grey.shade300, Colors.grey.shade300],
                    ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 15,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Icon(
              isCompleted ? Icons.check : icon,
              color: Colors.white,
              size: 24,
            ),
          ),
          spaceHeight(8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: isActive || isCompleted ? Colors.blueAccent : Colors.grey,
            ),
          ),
        ],
      );
    });
  }

  Widget _memberButton(String text, int value) {
    return Obx(() {
      final bool isSelected = controller.selectedMember.value == value;

      return GestureDetector(
        onTap: () {
          controller.selectMember(value);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 45,
          width: 65,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            gradient: isSelected
                ? customLinearColor()
                : LinearGradient(
                    colors: [Color(0xFFF3F6FB), Color(0xFFF3F6FB)],
                  ),
            borderRadius: BorderRadius.circular(15),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 12,
                      offset: const Offset(0, 5),
                    ),
                  ]
                : [],
          ),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : Colors.black87,
            ),
          ),
        ),
      );
    });
  }

  Widget _buildInsuranceForm() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Title
              const Text(
                "Insurance Details",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E2A5A),
                ),
              ),
        
              spaceHeight(20),
        
              /// Coverage Amount
              customDropdown(
                label: 'Coverage Amount',
                value: "₹5 Lakh",
                items: const ["₹5 Lakh", "₹10 Lakh", "₹20 Lakh"],
                onChanged: (value) {},
              ),
        
              spaceHeight(18),
        
              /// Policy Term
              customDropdown(
                label: 'Policy Term',
                value: "1 Year",
                items: const ["1 Year", "2 Years", "3 Years"],
                onChanged: (value) {},
              ),
        
              spaceHeight(18),
        
              /// Members
              const Text(
                "Number of Members",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
              spaceHeight(10),
        
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _memberButton("1", 1),
                  _memberButton("2", 2),
                  _memberButton("3", 3),
                  _memberButton("4+", 4),
                ],
              ),
            ],
          ),
        ),
        spaceHeight(120),
      ],
    );
  }

  Widget _buildProfileForm() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Title
              const Text(
                "Personal Details",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E2A5A),
                ),
              ),
        
              spaceHeight(20),
        
              ///name
              customTextField(
                label: 'Full Name',
                hintText: "Enter Your Full Name",
                controller: controller.nameController,
              ),
              spaceHeight(10),
        
              ///dob
              customTextField(
                label: "Date of Birth",
                hintText: "dd/mm/yyyy",
                icon: Icons.calendar_today_outlined,
                controller: controller.dobController,
                isReadOnly: true,
                onTap: controller.pickDate,
              ),
              spaceHeight(10),
        
              ///mobile number
              customTextField(
                label: "Mobile Number",
                hintText: "Enter your mobile number",
                icon: Icons.phone_outlined,
                controller: controller.numberController,
                maxLength: 10,
                keyboardType: TextInputType.phone,
                onChanged: (value) {
                  if (value.length == 10) {
                    FocusScope.of(Get.context!).unfocus();
                  }
                },
              ),
              spaceHeight(10),
        
              ///email address
              customTextField(
                label: "Email Address",
                hintText: "Enter your email address",
                icon: Icons.email_outlined,
                controller: controller.emailController,
                keyboardType: TextInputType.emailAddress,
              ),
            ],
          ),
        ),
        spaceHeight(50)
      ],
    );
  }

  Widget _buildNomineeForm() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Title
              const Text(
                "Nominee Details",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E2A5A),
                ),
              ),
        
              spaceHeight(20),
        
              ///name
              customTextField(
                label: 'Nominee Name',
                hintText: "Enter Nominee Name",
                controller: controller.nomineeNameController,
              ),
              spaceHeight(10),
        
              ///dob
              customDropdown(
                label: 'Relationship',
                value: 'Select Relation',
                items: [
                  'Spouse',
                  'Father',
                  'Mother',
                  'Sister',
                  'Brother',
                  'Son',
                  'Daughter',
                ],
                onChanged: (value) {
                  controller.relationController.value = value ?? '';
                },
              ),
              spaceHeight(10),
        
              ///mobile number
              customTextField(
                label: "Date of Birth",
                hintText: "dd/mm/yyyy",
                icon: Icons.calendar_today_outlined,
                controller: controller.nomineeDOBController,
                isReadOnly: true,
                onTap: controller.pickDate,
              ),
              spaceHeight(10),
            ],
          ),
        ),
        spaceHeight(120)
      ],
    );
  }

  Widget _buildNextSubmit() {
    return Obx(
      () => Row(
        children: [
          /// Previous Button
          if (controller.selectIndex.value > 1)
            Expanded(
              flex: 1,
              child: customButton(
                buttonName: 'Previous',
                onTap: controller.previousStep,
              ),
            ),

          if (controller.selectIndex.value > 1) spaceWidth(15),

          Expanded(
            flex: 2,
            child: customButton(
              buttonName: controller.selectIndex.value == 3
                  ? 'Proceed To Payment →'
                  : 'Next Step →',
              onTap: controller.selectIndex.value == 3
                  ? ()=> controller.navigateTo(RouteNames.paymentMethodScreen)
                  : controller.nextStep,
            ),
          ),
        ],
      ),
    );
  }
}
