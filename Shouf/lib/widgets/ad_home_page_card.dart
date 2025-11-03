import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:plat/models/ad.dart';
import 'package:get/get.dart';
import 'package:plat/pages/ad_pages/ad_details_page.dart';

class AdCard extends StatefulWidget {
  final Ad ad;

  const AdCard({super.key, required this.ad});

  @override
  State<AdCard> createState() => _AdCardState();
}

class _AdCardState extends State<AdCard> {
  int _pageIndex = 0;
  bool _liked = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.primaryColor;

    return GestureDetector(
      onTap: () => Get.to(() => AdDetailsPage(adId: widget.ad.id)),
      child: Card(
        margin: EdgeInsets.zero,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14.r),
        ),
        elevation: 3,
        child: Padding(
          padding: EdgeInsets.all(12.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Vendor avatar + name
              Row(
                children: [
                  CircleAvatar(
                    radius: 22.r,
                    backgroundColor: Colors.grey.shade200,
                    child: widget.ad.vendorLogoUrl != null &&
                        widget.ad.vendorLogoUrl!.isNotEmpty
                        ? ClipRRect(
                      borderRadius: BorderRadius.circular(22.r),
                      child: Image.network(
                        widget.ad.vendorLogoUrl!,
                        width: 44.w,
                        height: 44.w,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Icon(
                          Icons.store,
                          size: 22.r,
                          color: primary,
                        ),
                      ),
                    )
                        : Icon(Icons.store, size: 22.r, color: primary),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Text(
                      widget.ad.vendorName ?? "Vendor",
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 15.sp,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 12.h),

              // Bigger image
              Container(
                height: 260.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14.r),
                  color: Colors.grey.shade100,
                ),
                clipBehavior: Clip.hardEdge,
                child: widget.ad.images.isNotEmpty
                    ? PageView.builder(
                  onPageChanged: (i) => setState(() => _pageIndex = i),
                  itemCount: widget.ad.images.length,
                  itemBuilder: (context, index) {
                    final url = widget.ad.images[index];
                    return Image.network(
                      url,
                      fit: BoxFit.contain,
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;
                        return Center(
                          child: SizedBox(
                            width: 30.w,
                            height: 30.w,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.w,
                            ),
                          ),
                        );
                      },
                      errorBuilder: (_, __, ___) => Container(
                        color: Colors.grey.shade300,
                        child: Center(
                          child: Icon(
                            Icons.broken_image,
                            size: 48.r,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    );
                  },
                )
                    : Center(
                  child: Icon(
                    Icons.image,
                    size: 48.r,
                    color: Colors.grey,
                  ),
                ),
              ),

              // dots indicator
              if (widget.ad.images.length > 1) ...[
                SizedBox(height: 8.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(widget.ad.images.length, (i) {
                    final selected = i == _pageIndex;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: EdgeInsets.symmetric(horizontal: 3.w),
                      width: selected ? 18.w : 8.w,
                      height: 6.h,
                      decoration: BoxDecoration(
                        color: selected
                            ? theme.colorScheme.primary
                            : Colors.grey.shade400,
                        borderRadius: BorderRadius.circular(3.r),
                      ),
                    );
                  }),
                ),
              ],

              SizedBox(height: 12.h),

              // Ad title (separate line)
              Text(
                widget.ad.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 18.sp,
                  color: Colors.black87,
                ),
              ),

              SizedBox(height: 8.h),

              // Tags row (limited with dots)
              if (widget.ad.tags.isNotEmpty) ...[
                SizedBox(
                  height: 32.h,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      ..._buildTagChips(theme),
                    ],
                  ),
                ),
                SizedBox(height: 8.h),
              ],

              // views text
              Text(
                '${widget.ad.views} views',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: Colors.grey.shade600,
                ),
              ),

              SizedBox(height: 10.h),

              // actions row (smaller icons)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // left: like & share
                  Row(
                    children: [
                      InkWell(
                        borderRadius: BorderRadius.circular(6.r),
                        onTap: () => setState(() => _liked = !_liked),
                        child: Row(
                          children: [
                            Icon(
                              _liked ? Icons.favorite : Icons.favorite_border,
                              size: 18.r,
                              color: _liked
                                  ? Colors.red
                                  : theme.iconTheme.color,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              "Like",
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 16.w),

                      InkWell(
                        borderRadius: BorderRadius.circular(6.r),
                        onTap: () {
                          // implement share
                        },
                        child: Row(
                          children: [
                            Icon(Icons.share, size: 18.r),
                            SizedBox(width: 4.w),
                            Text("Share", style: theme.textTheme.bodySmall),
                          ],
                        ),
                      ),
                    ],
                  ),

                  // right: call button
                  IconButton(
                    onPressed: () {
                      if (widget.ad.phone != null &&
                          widget.ad.phone!.isNotEmpty) {
                        // implement phone call
                      } else {
                        Get.snackbar("Info", "Phone number not available");
                      }
                    },
                    icon: Icon(Icons.phone, size: 20.r),
                    color: theme.primaryColor,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildTagChips(ThemeData theme) {
    const maxTagsToShow = 3;
    final tags = widget.ad.tags;

    final chips = tags.take(maxTagsToShow).map((tag) {
      return Container(
        margin: EdgeInsets.only(right: 6.w),
        child: Chip(
          label: Text(tag,
              style: theme.textTheme.bodySmall?.copyWith(
                color: Colors.black87,
              )),
          backgroundColor: Colors.grey.shade200,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          padding: EdgeInsets.symmetric(horizontal: 6.w),
        ),
      );
    }).toList();

    if (tags.length > maxTagsToShow) {
      chips.add(
        Container(
          margin: EdgeInsets.only(right: 6.w),
          child: Chip(
            label: const Text("..."),
            backgroundColor: Colors.grey.shade300,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ),
      );
    }

    return chips;
  }
}
