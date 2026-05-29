import 'package:base_module/base/base_controller.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class NotificationController extends BaseController{
  var notificationList = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadDummyData();
  }

  void loadDummyData() {
    notificationList.assignAll([
      {
        "icon": Icons.shield_outlined,
        "title": "Policy Renewal Reminder",
        "subtitle": "Your Motor Insurance expires in 45 days",
        "time": "2h ago",
        "isRead": false,
      },
      {
        "icon": Icons.health_and_safety_outlined,
        "title": "Health Claim Approved",
        "subtitle": "Your recent claim has been approved",
        "time": "1 day ago",
        "isRead": false,
      },
      {
        "icon": Icons.card_membership_outlined,
        "title": "New Policy Offer",
        "subtitle": "Get 20% discount on new plans",
        "time": "3 days ago",
        "isRead": true,
      },
    ]);
  }

  void toggleRead(int index) {
    notificationList[index]['isRead'] != notificationList[index]['isRead'];
    notificationList.refresh();
  }

  int get unreadCount =>
      notificationList.where((e) => !e['isRead'].value).length;
}