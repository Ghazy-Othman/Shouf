// lib/pages/vendor/vendor_profile_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:plat/models/ad.dart';
import 'package:plat/pages/vendor_profile/vendor_profile_controller.dart';
import 'package:plat/theme/app_theme.dart';
import 'package:plat/models/ad_model.dart';

class VendorProfilePage extends StatelessWidget {
  final int? vendorId;
  const VendorProfilePage({super.key, this.vendorId});

  @override
  Widget build(BuildContext context) {
    // instantiate controller with optional vendorId
    final controller = Get.put(VendorProfileController(vendorId: vendorId));
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Vendor'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              // TODO: share vendor profile
              Get.snackbar('Share', 'Share vendor');
            },
          )
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final vendor = controller.vendor.value!;
        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // header card with gradient
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14.r),
                  gradient: AppTheme.mysticForestGradient,
                ),
                child: Row(
                  children: [
                    // logo/avatar
                    CircleAvatar(
                      radius: 44.r,
                      backgroundColor: Colors.white,
                      backgroundImage:
                      (vendor.logo != null && vendor.logo!.isNotEmpty)
                          ? NetworkImage(vendor.logo!)
                          : null,
                      child: (vendor.logo == null || vendor.logo!.isEmpty)
                          ? Icon(Icons.store, size: 36.r, color: AppTheme.forestGreen)
                          : null,
                    ),
                    SizedBox(width: 14.w),

                    // name + rating
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            vendor.shopName,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 20.sp,
                            ),
                          ),
                          SizedBox(height: 6.h),
                          Row(
                            children: [
                              Icon(Icons.star, color: Colors.amber, size: 18.r),
                              SizedBox(width: 6.w),
                              Text(
                                vendor.rating.toStringAsFixed(1),
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                '• ${vendor.ads.length} ads',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8.h),
                          if (vendor.address != null && vendor.address!.isNotEmpty)
                            Text(
                              vendor.address!,
                              style: theme.textTheme.bodySmall
                                  ?.copyWith(color: Colors.white70),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 14.h),

              // actions row: call, website
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: controller.callPhone,
                      icon: const Icon(Icons.phone),
                      label: const Text('Call'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.forestGreen,
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: controller.openWebsite,
                      icon: const Icon(Icons.link),
                      label: const Text('Website'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.forestGreen,
                        side: BorderSide(color: AppTheme.forestGreen),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 16.h),

              // tags row (horizontal chips) — show limited and allow overflow with ellipsis
              if (vendor.tags.isNotEmpty) ...[
                Wrap(
                  spacing: 8.w,
                  runSpacing: 8.h,
                  children: vendor.tags.take(6).map((t) {
                    return Chip(
                      label: Text(t),
                      backgroundColor: Colors.grey.shade100,
                      padding: EdgeInsets.symmetric(horizontal: 8.w),
                    );
                  }).toList(),
                ),
                SizedBox(height: 12.h),
              ],

              // description
              Text('About', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              SizedBox(height: 8.h),
              Text(
                vendor.description ?? 'No description provided.',
                style: theme.textTheme.bodyLarge,
              ),

              SizedBox(height: 16.h),



              // social links
              if (vendor.socialLinks.isNotEmpty) ...[
                Text('Social', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                SizedBox(height: 8.h),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: vendor.socialLinks.map((s) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 6.h),
                      child: Row(
                        children: [
                          Icon(Icons.link, size: 18.r, color: AppTheme.forestGreen),
                          SizedBox(width: 8.w),
                          Expanded(child: Text(s, style: theme.textTheme.bodyMedium?.copyWith(color: AppTheme.turquoise))),
                        ],
                      ),
                    );
                  }).toList(),
                ),
                SizedBox(height: 16.h),
              ],

              // Ads list header
              Text('Ads', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              SizedBox(height: 12.h),

              // Ads
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: vendor.ads.length,
                separatorBuilder: (_, __) => SizedBox(height: 12.h),
                itemBuilder: (_, idx) {
                  final Ad ad = vendor.ads[idx];
                  return _buildAdRow(ad, theme);
                },
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildAdRow(Ad ad, ThemeData theme) {
    return GestureDetector(
      onTap: () {
        // TODO: navigate to ad details
        Get.snackbar('Ad Click', ad.title);
      },
      child: Container(
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(12.r),
        ),
        padding: EdgeInsets.all(12.w),
        child: Row(
          children: [
            // image
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: ad.images.isNotEmpty
                  ? Image.network(
                ad.images.first,
                width: 120.w,
                height: 80.h,
                fit: BoxFit.cover,
              )
                  : Container(
                width: 120.w,
                height: 80.h,
                color: Colors.grey.shade200,
                child: Icon(Icons.image, size: 36.r, color: Colors.grey),
              ),
            ),
            SizedBox(width: 12.w),

            // title + meta
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(ad.title, style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold)),
                  SizedBox(height: 6.h),
                  Text('${ad.views} views ', style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey)),
                  SizedBox(height: 6.h),
                  Text(ad.content, maxLines: 2, overflow: TextOverflow.ellipsis, style: theme.textTheme.bodyMedium),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBusinessHours(dynamic hours, ThemeData theme) {
    // if hours is map/dictionary
    if (hours is Map) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: hours.entries.map<Widget>((e) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 4.h),
            child: Row(
              children: [
                Icon(Icons.watch_later, size: 16.r, color: AppTheme.forestGreen),
                SizedBox(width: 8.w),
                Expanded(child: Text('${_prettyKey(e.key)}: ${e.value}', style: theme.textTheme.bodyMedium)),
              ],
            ),
          );
        }).toList(),
      );
    }
    // if hours is plain string
    return Text(hours.toString(), style: theme.textTheme.bodyMedium);
  }

  String _prettyKey(String key) {
    return key.replaceAll('-', ' ').toUpperCase();
  }
}
