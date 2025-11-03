import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:plat/pages/vendors_tab/controller/vendors_tab_controller.dart';
import 'package:plat/pages/vendors_tab/vendor_details_page.dart';
import 'package:plat/theme/app_theme.dart';

class VendorsTab extends StatelessWidget {
  const VendorsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(VendorsController());

    return Scaffold(
      appBar: AppBar(title: const Text("Vendors")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.vendors.isEmpty) {
          return RefreshIndicator(
            onRefresh: controller.fetchVendors,
            child: ListView(
              physics: AlwaysScrollableScrollPhysics(),
              children: [
                SizedBox(height: 70.h,) ,
                Center(child: Text("No vendors available"))
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: controller.fetchVendors,
          child: ListView.builder(
            padding: EdgeInsets.all(12.w),
            itemCount: controller.vendors.length,
            itemBuilder: (_, index) {
              final vendor = controller.vendors[index];
              return GestureDetector(
                onTap: () {
                  Get.to(() => VendorDetailsPage(vendor: vendor));
                },
                child: Card(
                  margin: EdgeInsets.only(bottom: 12.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  elevation: 2,
                  child: Padding(
                    padding: EdgeInsets.all(12.w),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Vendor avatar
                        CircleAvatar(
                          radius: 28.r,
                          backgroundColor: Colors.grey.shade200,
                          backgroundImage: vendor['logo'] != null
                              ? NetworkImage(vendor['logo'])
                              : null,
                          child: vendor['logo'] == null
                              ? Icon(Icons.store,
                              size: 28.r, color: AppTheme.turquoise)
                              : null,
                        ),
                        SizedBox(width: 12.w),

                        // Vendor info
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                vendor['shop_name'] ?? "Unnamed Vendor",
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              4.verticalSpace,
                              Row(
                                children: [
                                  Icon(Icons.star,
                                      size: 16.r, color: Colors.amber),
                                  SizedBox(width: 4.w),
                                  Text(
                                    vendor['rating'].toString(),
                                    style: Theme.of(context).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                              8.verticalSpace,

                              // Tags row with ellipsis if overflow
                              LayoutBuilder(
                                builder: (context, constraints) {
                                  final tags =
                                  List<String>.from(vendor['tags'] ?? []);
                                  final maxWidth = constraints.maxWidth;
                                  double usedWidth = 0;
                                  List<Widget> chips = [];

                                  for (final tag in tags) {
                                    final textPainter = TextPainter(
                                      text: TextSpan(
                                          text: tag,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall),
                                      maxLines: 1,
                                      textDirection: TextDirection.ltr,
                                    )..layout();

                                    final chipWidth = textPainter.width + 32.w;
                                    if (usedWidth + chipWidth > maxWidth) {
                                      chips.add(const Text("..."));
                                      break;
                                    }
                                    usedWidth += chipWidth;
                                    chips.add(
                                      Container(
                                        margin: EdgeInsets.only(right: 6.w),
                                        child: Chip(
                                          label: Text(tag),
                                          backgroundColor:
                                          AppTheme.turquoise.withOpacity(0.1),
                                          labelStyle: TextStyle(
                                            color: AppTheme.turquoise,
                                            fontSize: 12.sp,
                                          ),
                                        ),
                                      ),
                                    );
                                  }

                                  return Wrap(children: chips);
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
