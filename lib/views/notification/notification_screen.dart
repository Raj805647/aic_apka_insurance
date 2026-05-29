import 'package:flutter/material.dart';
import 'package:flutter_projects/core/app_theme.dart';
import 'package:flutter_projects/core/helper_widget.dart';
import 'package:flutter_projects/views/notification/notification_controller.dart';
import 'package:get/get.dart';

class NotificationScreen extends StatelessWidget {
  NotificationScreen({super.key});

  final controller = Get.put(NotificationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F6FA),
      appBar: customAppbar(
        isLeadingHide: true,
        titleName: 'Notifications',
      ),
      body: SafeArea(
        child: Obx(
              () => ListView.builder(
            padding: const EdgeInsets.all(15),
            itemCount: controller.notificationList.length,
            itemBuilder: (context, index) {
              final notification =
              controller.notificationList[index];

              return _buildListTile(notification);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildListTile(Map<String,dynamic> notification) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Material(
        color: notification['isRead']
            ? Colors.white
            : const Color(0xffE8F2FF),
        borderRadius: BorderRadius.circular(16),
        elevation: notification['isRead'] ? 1 : 3,
        shadowColor: Colors.black12,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => controller.toggleRead(1),
          child: Container(
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// Icon
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: notification['isRead']
                        ? Colors.grey.shade100
                        : Colors.blue.shade100,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    notification['icon'],
                    color: notification['isRead']
                        ? Colors.grey
                        : Colors.blue,
                    size: 26,
                  ),
                ),

               spaceWidth( 14),

                /// Text Content
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [

                      /// Title Row
                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              notification['title'],
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color: notification['isRead']
                                    ? Colors.black87
                                    : Colors.black,
                              ),
                            ),
                          ),
                          if (!notification['isRead'])
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: Colors.blue,
                                shape: BoxShape.circle,
                              ),
                            )
                        ],
                      ),

                     spaceHeight(6),

                      Text(
                        notification['subtitle'],
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade600,
                        ),
                      ),

                     spaceHeight(10),

                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            notification['time'],
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade500,
                            ),
                          ),
                          GestureDetector(
                            onTap: () =>
                                controller.toggleRead(1),
                            child: Text(
                              notification['isRead']
                                  ? "Mark as Unread"
                                  : "Mark as Read",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: notification['isRead']
                                    ? Colors.grey
                                    : Colors.blue,
                              ),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
