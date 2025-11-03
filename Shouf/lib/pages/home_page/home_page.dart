//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:plat/pages/ad_pages/add_ad_page.dart';
import 'package:plat/pages/home_page/controller/home_page_controller.dart';
import 'package:plat/pages/notification/notification_page.dart';
import 'package:plat/search/search_delegate.dart';
import 'package:plat/widgets/ad_home_page_card.dart';
import 'package:shimmer/shimmer.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text(
            "Ads",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22.sp),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {
                showSearch(context: context, delegate: AdSearchDelegate());
              },
            ),
            IconButton(icon: const Icon(Icons.notifications), onPressed: () {
              Get.to(() => NotificationPage()) ;
            }),
          ],
        ),
        body: Obx(() {
          if (controller.isLoading.value) {
            return ListView.builder(
              itemCount: 5,
              padding: EdgeInsets.all(12.w),
              itemBuilder: (context, index) => _buildShimmerCard(context),
            );
          }

          final adsList = controller.ads;

          return RefreshIndicator(
            onRefresh: controller.fetchData,
            child: ListView.separated(
              padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.w),
              itemCount: adsList.length + 1,
              separatorBuilder: (_, __) =>
                  Divider(height: 16.h, color: Colors.grey.shade300),
              itemBuilder: (context, index) {
                if (index == 0) {
                  // Create-new-ad box
                  return Container(
                    margin: EdgeInsets.only(bottom: 8.h),
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(12.r),
                      boxShadow: [
                        BoxShadow(color: Colors.black12, blurRadius: 4),
                      ],
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Theme.of(context).primaryColor,
                          child: Icon(
                            Icons.picture_in_picture,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: TextButton(
                            onPressed: () async {
                              final res = await Get.to(() => AddAdPage());
                              if (res != null && (res as bool)) {
                                controller.fetchData();
                              }
                            },
                            style: TextButton.styleFrom(
                              alignment: Alignment.centerLeft,
                            ),
                            child: Text(
                              "Create new ad...",
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ),
                        ),
                        PopupMenuButton<String>(
                          icon: const Icon(Icons.filter_list),
                          onSelected: (value) {
                            controller.applyFilter(value);
                          },
                          itemBuilder: (context) => [
                            const PopupMenuItem(
                              value: 'views_desc',
                              child: Text("Sort by views (desc)"),
                            ),
                            const PopupMenuItem(
                              value: 'views_asc',
                              child: Text("Sort by views (asc)"),
                            ),
                            const PopupMenuDivider(),
                            const PopupMenuItem(
                              value: 'date_desc',
                              child: Text("Sort by date (desc)"),
                            ),
                            const PopupMenuItem(
                              value: 'date_asc',
                              child: Text("Sort by date (asc)"),
                            ),
                            const PopupMenuDivider(),
                            const PopupMenuItem(
                              value: 'tags',
                              child: Text("Filter by tags"),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                }

                return AdCard(ad: adsList[index-1]);
              },
            ),
          );
        }),
      ),
    );
  }

  // shimmer card (same as before)
  Widget _buildShimmerCard(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // avatar + name/title
            Row(
              children: [
                Container(
                  width: 40.w,
                  height: 40.w,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                ),
                SizedBox(width: 10.w),
                Container(height: 12.h, width: 150.w, color: Colors.white),
              ],
            ),
            SizedBox(height: 12.h),
            Container(
              height: 12.h,
              width: double.infinity,
              color: Colors.white,
            ),
            SizedBox(height: 8.h),
            Container(height: 12.h, width: 220.w, color: Colors.white),
            SizedBox(height: 12.h),
            Container(
              height: 180.h,
              width: double.infinity,
              color: Colors.white,
            ),
            SizedBox(height: 10.h),
            Row(
              children: [
                Container(height: 12.h, width: 60.w, color: Colors.white),
                Spacer(),
                Container(height: 12.h, width: 40.w, color: Colors.white),
                SizedBox(width: 8.w),
                Container(height: 12.h, width: 40.w, color: Colors.white),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
