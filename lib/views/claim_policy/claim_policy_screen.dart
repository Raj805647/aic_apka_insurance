import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_projects/core/app_theme.dart';
import 'package:flutter_projects/core/helper_widget.dart';
import 'package:flutter_projects/views/claim_policy/claim_policy_controller.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';

class ClaimPolicyScreen extends StatelessWidget {
  ClaimPolicyScreen({super.key});
  final controller = Get.find<ClaimPolicyController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.themeColour,
      appBar: customAppbar(isLeadingHide: true, titleName: 'File a Claim'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  customDropdown(
                    value: "Select Policy",
                    label: 'Policy',
                    items: [
                      "Health Optima Plan - POL-2026-45892",
                      "Family Health Cover - POL-2025-33221",
                    ],
                    onChanged: (value) {
                      controller.selectedPolicy.value = value;
                    },
                  ),

                  spaceHeight(20),
                  customDropdown(
                    value: "Select Claim Type ",
                    label: 'Claim Type',
                    items: ["Medical Treatment", "Hospitalization", "Surgery"],
                    onChanged: (value) {
                      controller.selectedClaimType.value = value;
                    },
                  ),
                  spaceHeight(20),
                  customTextField(
                    label: 'Claim Amount',
                    hintText: 'Enter Claim Mount',
                    controller: controller.amountController,
                    keyboardType: TextInputType.number,
                  ),
                  spaceHeight(20),
                  customTextField(
                    label: "Description",
                    hintText: 'Description the Incident...',
                    controller: controller.descriptionController,
                    maxLines: 3,
                  ),

                  spaceHeight(20),
                  _buildImageUpload(),
                ],
              ),
            ),
            spaceHeight(20),
            customButton(buttonName: 'Submit Claim', onTap: () {}),
          ],
        ),
      ),
    );
  }

  Widget _buildImageUpload() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Upload Document',
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1E2A5A),
          ),
        ),
        spaceHeight(8),
        Obx(
          () => (controller.imageController.selectedImage.value != null)
              ? Align(
                  alignment: AlignmentGeometry.center,
                  child: Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      image: DecorationImage(
                        image: FileImage(
                          File(
                            controller
                                .imageController
                                .selectedImage
                                .value!
                                .path,
                          ),
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Align(
                      alignment: Alignment.topRight,
                      child: GestureDetector(
                        onTap: () => controller.imageController.clearImages(),
                        child: Container(
                          decoration: const BoxDecoration(
                            color: Colors.black54,
                            shape: BoxShape.circle,
                          ),
                          padding: const EdgeInsets.all(4),
                          child: const Icon(
                            Icons.close,
                            size: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                )
              : GestureDetector(
                  onTap: () {
                    controller.imageController.showImageSourceDialog(
                      Get.context!,
                      (image) =>
                          controller.imageController.selectedImage.value =
                              image!,
                    );
                  },
                  child: SizedBox(
                    width: double.infinity,
                    height: 150,
                    child: DottedBorder(
                      options: RoundedRectDottedBorderOptions(
                        color: Colors.blue.shade300,
                        strokeWidth: 1.5,
                        dashPattern: const [6, 4],
                        // borderType: BorderType.RRect,
                        radius: const Radius.circular(20),
                      ),

                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.blue.shade100,
                              ),
                              child: Icon(
                                Icons.cloud_upload_outlined,
                                size: 28,
                                color: Colors.blue.shade700,
                              ),
                            ),
                            spaceHeight(14),
                            Text(
                              "Click to upload documents",
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            spaceHeight(6),
                            Text(
                              "Medical bills, prescriptions,\n discharge summary",
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.grey.shade600,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
        ),
        spaceHeight(15),
        Container(
          padding: EdgeInsets.all(10),
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.blue.shade50.withOpacity(0.3),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            '📋 Required: Medical bills, prescriptions, discharge summary, lab reports',
            style: TextStyle(fontSize: 12, color: Colors.blue),
          ),
        ),
      ],
    );
  }
}
