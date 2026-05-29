import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_projects/core/app_theme.dart';
import 'package:flutter_projects/core/helper_widget.dart';
import 'package:flutter_projects/views/edit_profile/edit_profile_controller.dart';
import 'package:get/get.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';

class EditProfileScreen extends StatelessWidget {
  EditProfileScreen({super.key});

  final controller = Get.put(EditProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.themeColour,
      appBar: customAppbar(isLeadingHide: true, titleName: 'Edit Profile'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Obx(()=> controller.imageController.selectedImage.value != null
                        ? Container(
                            height: 120,
                            width: 120,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: customLinearColor(),
                              image: DecorationImage(
                                fit: BoxFit.cover,
                                image: FileImage(
                                  File(
                                    controller
                                        .imageController
                                        .selectedImage
                                        .value!
                                        .path,
                                  ),
                                ),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 15,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                          )
                        : Container(
                            height: 120,
                            width: 120,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: customLinearColor(),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 15,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: const Center(
                              child: Text(
                                "P",
                                style: TextStyle(
                                  fontSize: 40,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                  ),

                  GestureDetector(
                    onTap: () {
                      controller.imageController.showImageSourceDialog(
                        context,
                        (image) =>
                            controller.imageController.selectedImage.value =
                                image!,
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.edit,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),

              spaceHeight(30),

              Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 25),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                child: Column(
                  children: [
                    customTextField(
                      label: "Full Name",
                      hintText: "Enter your full name",
                      icon: Icons.person_outline,
                      controller: controller.nameController,
                    ),

                    spaceHeight(20),

                    customTextField(
                      label: "Email Address",
                      hintText: "Enter your email address",
                      icon: Icons.email_outlined,
                      controller: controller.emailController,
                      keyboardType: TextInputType.emailAddress,
                    ),

                    spaceHeight(20),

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
                  ],
                ),
              ),
              spaceHeight(40),
              customButton(buttonName: 'Update Profile', onTap: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
