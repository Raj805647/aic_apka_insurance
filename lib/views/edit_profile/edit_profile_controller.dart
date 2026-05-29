import 'package:base_module/base/base_controller.dart';
import 'package:base_module/helper/helper_image_picker.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class EditProfileController extends BaseController{
  final imageController = Get.put(ImagePickerController());
  final nameController = TextEditingController();
  final mobileController = TextEditingController();
  final emailController = TextEditingController();
  final addressController = TextEditingController();
}