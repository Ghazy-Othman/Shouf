import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:plat/pages/my_ads_tab/my_ads_tab_controller.dart';

class MyAdsTab extends StatelessWidget {
  const MyAdsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MyAdsController());

    return Scaffold(
      appBar: AppBar(title: const Text("My Ads")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.myAds.isEmpty) {
          return RefreshIndicator(
            onRefresh: controller.fetchMyAds,
            child: ListView(
              physics: AlwaysScrollableScrollPhysics(),
              children: [
                SizedBox(height: 70.h),
                const Center(child: Text("No ads found")),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: controller.fetchMyAds,
          child: ListView.separated(
            padding: EdgeInsets.all(12.w),
            itemCount: controller.myAds.length,
            separatorBuilder: (_, __) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              final ad = controller.myAds[index];
              return GestureDetector(
                onLongPress: () {
                  Get.defaultDialog(
                    title: "Delete Ad",
                    middleText: "Are you sure you want to delete this ad?",
                    textCancel: "Cancel",
                    textConfirm: "Delete",
                    confirmTextColor: Colors.white,
                    onConfirm: () {
                      controller.deleteAd(ad['id']);
                      Get.back();
                    },
                  );
                },
                child: _AdCard(ad: ad),
              );
            },
          ),
        );
      }),
    );
  }
}

class _AdCard extends StatelessWidget {
  final Map<String, dynamic> ad;

  const _AdCard({required this.ad});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final status = ad['status'] ?? "Draft";

    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4.r,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title & Status Chip
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  ad['title'] ?? "Untitled",
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              _statusChip(status),
            ],
          ),
          SizedBox(height: 8.h),

          // Content Preview
          Text(
            ad['content'] ?? "",
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium,
          ),

          SizedBox(height: 8.h),

          // First image (if available)
          if (ad['images'] != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: Image.network(
                ad['images'][0],
                height: 150.h,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
        ],
      ),
    );
  }

  Widget _statusChip(String status) {
    Color color;
    switch (status.toLowerCase()) {
      case "published":
        color = Colors.green;
        break;
      case "pending":
        color = Colors.orange;
        break;
      case "rejected":
        color = Colors.red;
        break;
      default:
        color = Colors.grey;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        status,
        style: TextStyle(color: color, fontWeight: FontWeight.bold),
      ),
    );
  }
}
