import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:plat/models/ad.dart';
import 'package:plat/theme/app_theme.dart';
import 'package:plat/widgets/ad_home_page_card.dart';

class VendorDetailsPage extends StatelessWidget {
  final Map<String, dynamic> vendor;

  const VendorDetailsPage({super.key, required this.vendor});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ads = vendor['ads'] as List<dynamic>? ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text(vendor['shop_name'] ?? "Vendor"),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Vendor Header
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 40.r,
                  backgroundColor: Colors.grey.shade200,
                  backgroundImage: vendor['logo'] != null
                      ? NetworkImage(vendor['logo'])
                      : null,
                  child: vendor['logo'] == null
                      ? Icon(Icons.store,
                      size: 40.r, color: AppTheme.turquoise)
                      : null,
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        vendor['shop_name'] ?? "Unnamed Vendor",
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.amber, size: 18.r),
                          SizedBox(width: 4.w),
                          Text(
                            vendor['rating'].toString(),
                            style: theme.textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 16.h),

            // Vendor description
            if (vendor['description'] != null)
              Text(
                vendor['description'],
                style: theme.textTheme.bodyMedium,
              ),

            SizedBox(height: 16.h),

            // Contact info
            _infoRow(Icons.phone, vendor['phone_number']),
            _infoRow(Icons.language, vendor['website_url']),
            _infoRow(Icons.location_on, vendor['address']),

            SizedBox(height: 16.h),

            // Business hours
            if (vendor['business_hours'] != null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Business Hours",
                      style: theme.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.bold)),
                  SizedBox(height: 6.h),
                  Text(vendor['business_hours'],
                      style: theme.textTheme.bodyMedium),
                  SizedBox(height: 16.h),
                ],
              ),

            // Social links
            if (vendor['social_links'] != null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Social Links",
                      style: theme.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.bold)),
                  SizedBox(height: 6.h),
                  Text(vendor['social_links'],
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(color: AppTheme.turquoise)),
                  SizedBox(height: 16.h),
                ],
              ),

            // Vendor Ads
            Text(
              "Ads",
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12.h),

            if (ads.isEmpty)
              Center(
                child: Padding(
                  padding: EdgeInsets.all(20.w),
                  child: Text("This vendor has no ads yet"),
                ),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: ads.length,
                separatorBuilder: (_, __) => SizedBox(height: 12.h),
                itemBuilder: (_, index) {
                  final ad = ads[index];
                  return AdCard(ad: Ad.fromJson(ad));
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String? value) {
    if (value == null || value.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: EdgeInsets.only(bottom: 6.h),
      child: Row(
        children: [
          Icon(icon, size: 18.r, color: AppTheme.turquoise),
          SizedBox(width: 8.w),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
