import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:plat/models/ai_ad_response.dart';
import 'package:plat/pages/ad_pages/controller/ai_optimized_page_controller.dart';
import 'package:plat/theme/app_theme.dart';

class AIOptimizePage extends StatelessWidget {
  final String originalTitle;
  final String originalContent;
  final AIAdResponse response;

  const AIOptimizePage({
    super.key,
    required this.originalTitle,
    required this.originalContent,
    required this.response,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(
      AIOptimizeController(
        response: response,
        originalTitle: originalTitle,
        originalContent: originalContent,
      ),
    );

    final theme = Theme.of(context);

    final allBullets = <String>{};
    response.variants.forEach((_, variant) {
      allBullets.addAll(variant.bullets);
    });

    return Scaffold(
      appBar: AppBar(title: const Text("AI Optimizer")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Choose Title", style: theme.textTheme.titleMedium),
            8.verticalSpace,
            Obx(
              () => _choiceTile(
                controller,
                originalTitle,
                controller.selectedTitle.value == originalTitle,
                isTitle: true,
              ),
            ),
            Obx(
              () => _choiceTile(
                controller,
                response.headline,
                controller.selectedTitle.value == response.headline,
                isTitle: true,
              ),
            ),
            24.verticalSpace,

            Text("Choose Content", style: theme.textTheme.titleMedium),
            8.verticalSpace,
            Obx(
              () => _choiceTile(
                controller,
                originalContent,
                controller.selectedContent.value == originalContent,
                isTitle: false,
              ),
            ),
            ...response.variants.entries.expand((entry) {
              final variant = entry.value;
              return [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: Text(
                    entry.key.toUpperCase(),
                    style: theme.textTheme.bodyLarge,
                  ),
                ),
                Obx(
                  () => _choiceTile(
                    controller,
                    variant.short,
                    controller.selectedContent.value == variant.short,
                    isTitle: false,
                  ),
                ),
                Obx(
                  () => _choiceTile(
                    controller,
                    variant.medium,
                    controller.selectedContent.value == variant.medium,
                    isTitle: false,
                  ),
                ),
                Obx(
                  () => _choiceTile(
                    controller,
                    variant.long,
                    controller.selectedContent.value == variant.long,
                    isTitle: false,
                  ),
                ),
              ];
            }),
            24.verticalSpace,

            Text("Select Bullets", style: theme.textTheme.titleMedium),
            8.verticalSpace,
            Obx(
              () => Wrap(
                spacing: 8.w,
                runSpacing: 8.h,
                children: allBullets.map((bullet) {
                  final isSelected = controller.selectedBullets.contains(
                    bullet,
                  );
                  return FilterChip(
                    label: Text(bullet),
                    selected: isSelected,
                    selectedColor: AppTheme.turquoise,
                    onSelected: (_) => controller.toggleBullet(bullet),
                  );
                }).toList(),
              ),
            ),
            32.verticalSpace,

            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  Get.back(result: controller.buildResult());
                },
                child: const Text("Apply Selection"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _choiceTile(
    AIOptimizeController controller,
    String text,
    bool selected, {
    required bool isTitle,
  }) {
    return InkWell(
      onTap: () {
        if (isTitle) {
          controller.chooseTitle(text);
        } else {
          controller.chooseContent(text);
        }
      },
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(bottom: 8.h),
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          border: Border.all(
            color: selected ? AppTheme.turquoise : Colors.grey.shade400,
          ),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: selected ? AppTheme.turquoise : Colors.black87,
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
