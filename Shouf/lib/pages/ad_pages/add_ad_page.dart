import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:plat/models/ai_ad_response.dart';
import 'package:plat/pages/ad_pages/ai_optimized_page.dart';
import 'package:plat/pages/ad_pages/controller/add_ad_controller.dart';
import 'package:plat/pages/ad_pages/suggest_new_tag_page.dart';
import 'package:plat/theme/app_theme.dart';

class AddAdPage extends StatelessWidget {
  const AddAdPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddAdController());

    return Scaffold(
      appBar: AppBar(title: const Text('Add Ad')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            /// 📸 Image Picker
            Obx(
              () => GestureDetector(
                onTap: controller.pickImages,
                child: Container(
                  height: 180.h,
                  decoration: BoxDecoration(
                    gradient: AppTheme.mysticForestGradient,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: Colors.blue.shade100),
                  ),
                  child: controller.images.isNotEmpty
                      ? ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: controller.images.length,
                          separatorBuilder: (_, __) => SizedBox(width: 8.w),
                          itemBuilder: (_, index) => ClipRRect(
                            borderRadius: BorderRadius.circular(12.r),
                            child: Image.file(
                              controller.images[index],
                              fit: BoxFit.cover,
                              width: 150.w,
                              height: 180.h,
                            ),
                          ),
                        )
                      : const Center(
                          child: Icon(
                            Icons.add_a_photo,
                            size: 40,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),
            ),
            16.verticalSpace,

            /// 🏷️ Tag selection grid
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Select Tags",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                10.horizontalSpace,
                InkWell(
                  onTap: () async {
                    await Get.to(() => SuggestNewTagPage());
                    controller.fetchTags();
                  },
                  child: Text(
                    "Suggest new tag",
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: AppTheme.forestGreen,
                    ),
                  ),
                ),
              ],
            ),
            8.verticalSpace,
            Obx(() {
              if (controller.isLoadingTags.isTrue) {
                return Center(
                  child: CircularProgressIndicator(color: AppTheme.forestGreen),
                );
              }
              if (controller.tags.isEmpty) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(10.0),
                    child: Text("No tags available"),
                  ),
                );
              }
              return Wrap(
                spacing: 8.w,
                runSpacing: 8.h,
                children: controller.tags.map((tag) {
                  final isSelected = controller.selectedTags.any(
                    (selected) => selected.id == tag.id,
                  );

                  return GestureDetector(
                    onTap: () {
                      if (isSelected) {
                        controller.selectedTags.removeWhere(
                          (selected) => selected.id == tag.id,
                        );
                      } else {
                        controller.selectedTags.add(tag);
                      }
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 8.h,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppTheme.turquoise
                            : Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(
                          color: isSelected
                              ? AppTheme.turquoise
                              : Colors.grey.shade400,
                        ),
                      ),
                      child: Text(
                        tag.name,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: isSelected ? Colors.white : Colors.black87,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              );
            }),
            16.verticalSpace,

            /// 📝 Title
            TextField(
              controller: controller.titleController,
              decoration: const InputDecoration(labelText: 'Ad Title'),
            ),
            16.verticalSpace,

            /// 📝 Description with AI button
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller.descriptionController,
                    maxLines: 7,
                    decoration: const InputDecoration(
                      labelText: 'Ad Description',
                    ),
                  ),
                ),
                Obx(() {
                  if(controller.isAiLoading.isTrue){
                    return CircularProgressIndicator(color: AppTheme.forestGreen,);
                  }
                  return IconButton(
                    icon:  const Icon(
                      Icons.auto_awesome,
                      color: AppTheme.forestGreen,
                    ),
                    onPressed: ()  {
                      controller.optimizedAd();
                    },
                  );
                })
              ],
            ),

            24.verticalSpace,

            /// ✅ Submit button
            Obx(
              () => SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: controller.isLoading.value
                      ? null
                      : controller.submitAd,
                  icon: controller.isLoading.value
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.check),
                  label: Text(
                    controller.isLoading.value ? 'Adding...' : 'Add Ad',
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
