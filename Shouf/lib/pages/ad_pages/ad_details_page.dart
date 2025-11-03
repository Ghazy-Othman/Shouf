import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:get/get.dart';
import 'package:plat/pages/ad_pages/controller/ad_page_controller.dart';
import 'package:shimmer/shimmer.dart';
import 'package:plat/models/ad.dart';

class AdDetailsPage extends StatelessWidget {
  final int adId;

  const AdDetailsPage({super.key, required this.adId});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final controller = Get.put(AdDetailsController(adId));

    return Scaffold(
      appBar: AppBar(title: const Text("Ad Details")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return _buildShimmer(theme);
        }
        if (controller.ad.value == null) {
          return const Center(child: Text("Ad not found"));
        }
        return _buildContent(theme, controller.ad.value!);
      }),
    );
  }

  /// ✅ Shimmer Skeleton
  Widget _buildShimmer(ThemeData theme) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _shimmerBox(height: 28.h, width: 220.w),
          12.verticalSpace,
          Row(
            children: [
              _shimmerBox(height: 14.h, width: 100.w),
              16.horizontalSpace,
              _shimmerBox(height: 14.h, width: 80.w),
            ],
          ),
          16.verticalSpace,
          _shimmerBox(height: 200.h, width: double.infinity, radius: 12.r),
          20.verticalSpace,
          _shimmerBox(height: 14.h, width: double.infinity),
          8.verticalSpace,
          _shimmerBox(height: 14.h, width: double.infinity),
          8.verticalSpace,
          _shimmerBox(height: 14.h, width: 150.w),
          20.verticalSpace,
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: List.generate(
              4,
              (i) => _shimmerBox(height: 30.h, width: 60.w, radius: 20.r),
            ),
          ),
          30.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(
              3,
              (i) => Column(
                children: [
                  _shimmerBox(height: 36.h, width: 36.h, radius: 18.r),
                  6.verticalSpace,
                  _shimmerBox(height: 12.h, width: 40.w),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ✅ Real Content
  Widget _buildContent(ThemeData theme, Ad ad) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ad.title,
            style: theme.textTheme.headlineLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          12.verticalSpace,
          Row(
            children: [
              Icon(
                Icons.calendar_today,
                size: 16.sp,
                color: theme.colorScheme.primary,
              ),
              4.horizontalSpace,
              Text(
                DateFormat.yMMMd().format(ad.date),
                style: theme.textTheme.bodyMedium,
              ),
              16.horizontalSpace,
              Icon(
                Icons.visibility,
                size: 16.sp,
                color: theme.colorScheme.primary,
              ),
              4.horizontalSpace,
              Text("${ad.views} views", style: theme.textTheme.bodyMedium),
            ],
          ),
          16.verticalSpace,
          if (ad.images.isNotEmpty)
            SizedBox(
              height: 220.h,
              child: PageView.builder(
                itemCount: ad.images.length,
                itemBuilder: (context, index) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: Image.network(
                      ad.images[index],
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  );
                },
              ),
            ),
          20.verticalSpace,
          Text(ad.content, style: theme.textTheme.bodyLarge),
          20.verticalSpace,
          if (ad.tags.isNotEmpty) ...[
            Text(
              "Tags",
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            8.verticalSpace,
            Wrap(
              spacing: 8.w,
              runSpacing: 4.h,
              children: ad.tags
                  .map(
                    (tag) => Chip(
                      label: Text(tag),
                      backgroundColor: theme.colorScheme.primary.withOpacity(
                        0.1,
                      ),
                      labelStyle: TextStyle(color: theme.colorScheme.primary),
                    ),
                  )
                  .toList(),
            ),
            20.verticalSpace,
          ],
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _actionButton(theme, Icons.favorite_border, "${ad.views} Likes"),
              _actionButton(theme, Icons.share, "Share"),
              _actionButton(theme, Icons.phone, "Call"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _shimmerBox({double? width, double? height, double radius = 8}) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(radius.r),
        ),
      ),
    );
  }

  Widget _actionButton(ThemeData theme, IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: theme.colorScheme.primary, size: 28.sp),
        6.verticalSpace,
        Text(label, style: theme.textTheme.bodyMedium),
      ],
    );
  }
}
