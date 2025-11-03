import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:plat/pages/notification/controller/notifications_controller.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  Color _getStatusColor(String status, ThemeData theme) {
    switch (status) {
      case "published":
        return Colors.green;
      case "pending":
        return Colors.orange;
      case "rejected":
        return Colors.red;
      default:
        return theme.colorScheme.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final controller = Get.put(NotificationController());

    return Scaffold(
      appBar: AppBar(title: const Text("Notifications")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.notifications.isEmpty) {
          return const Center(child: Text("No notifications yet"));
        }
        return ListView.separated(
          padding: EdgeInsets.all(16.w),
          itemCount: controller.notifications.length,
          separatorBuilder: (_, __) => Divider(),
          itemBuilder: (context, index) {
            final notif = controller.notifications[index];
            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: ListTile(
                onTap: () {},
                // onTap: () => Get.to(() => NotificationDetailsPage(notification: notif),
                // ),
                title: Text(
                  notif.ad.title,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(notif.message, style: theme.textTheme.bodyMedium),
                    6.verticalSpace,
                    Text(
                      DateFormat.yMMMd().format(notif.createdAt),
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
                trailing: Text(
                  notif.status.toUpperCase(),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: _getStatusColor(notif.status, theme),
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
