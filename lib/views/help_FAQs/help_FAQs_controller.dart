import 'package:base_module/base/base_controller.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class HelpFAQsController extends GetxController {
  var helpItems = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    helpItems.assignAll([
      {
        "icon": Icons.call_outlined,
        "title": "Call Support",
        "subtitle": "1800-123-4567 (Toll Free)",
      },
      {
        "icon": Icons.email_outlined,
        "title": "Email Support",
        "subtitle": "support@aapkainsurance.com",
      },
      {
        "icon": Icons.chat_outlined,
        "title": "Live Chat",
        "subtitle": "Chat with our support team",
      },
      {
        "icon": Icons.help_outline,
        "title": "FAQs",
        "subtitle": "Frequently asked questions",
      },
    ]);
  }
}

