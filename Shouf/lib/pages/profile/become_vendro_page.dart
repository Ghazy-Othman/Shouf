import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:plat/pages/plans_page/plans_page.dart';
import 'package:plat/pages/profile/controller/become_vendor_controller.dart';

class BecomeVendorPage extends StatelessWidget {
  const BecomeVendorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BecomeVendorController());
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Become a Vendor")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Plan Selection Section
              Obx(
                () => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    controller.selectedPlan.value.isEmpty ? FilledButton(
                      onPressed: () async {
                        final selectedPlan = await Get.to(
                          () => const PlansPage(),
                        );
                        if (selectedPlan != null) {
                          controller.selectedPlan.value = selectedPlan;
                        }
                      },
                      child: const Text("Choose a Plan"),
                    ) : Text("Plan : ${controller.selectedPlan.value}"),
                    10.verticalSpace,
                    if (controller.selectedPlan.isNotEmpty)
                      Text(
                        "Selected Plan: ${controller.selectedPlan.value}",
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                  ],
                ),
              ),

              24.verticalSpace,

              // Shop Name (Required)
              TextFormField(
                controller: controller.shopNameController,
                decoration: const InputDecoration(labelText: "Shop Name *"),
                validator: (value) =>
                    value!.isEmpty ? "Shop name is required." : null,
              ),
              12.verticalSpace,

              // Address (Optional)
              TextFormField(
                controller: controller.addressController,
                decoration: const InputDecoration(labelText: "Address"),
              ),
              12.verticalSpace,

              // Description (Optional)
              TextFormField(
                controller: controller.descriptionController,
                decoration: const InputDecoration(labelText: "Description"),
                maxLines: 3,
              ),
              12.verticalSpace,

              // Phone Number (Required)
              TextFormField(
                controller: controller.phoneController,
                decoration: const InputDecoration(labelText: "Phone Number *"),
                keyboardType: TextInputType.phone,
                validator: (value) =>
                    value!.isEmpty ? "Phone number is required." : null,
              ),
              12.verticalSpace,

              // Website (Optional)
              TextFormField(
                controller: controller.websiteController,
                decoration: const InputDecoration(
                  labelText: "Website URL (Optional)",
                ),
              ),
              12.verticalSpace,

              // Facebook (Optional)
              TextFormField(
                controller: controller.facebookController,
                decoration: const InputDecoration(
                  labelText: "Facebook Link (Optional)",
                ),
              ),
              12.verticalSpace,

              // Instagram (Optional)
              TextFormField(
                controller: controller.instagramController,
                decoration: const InputDecoration(
                  labelText: "Instagram Link (Optional)",
                ),
              ),
              24.verticalSpace,

              // Upload Logo Button
              ElevatedButton.icon(
                onPressed: controller.pickImage,
                icon: const Icon(Icons.upload),
                label: const Text("Upload Shop Logo"),
              ),
              12.verticalSpace,

              // Show Logo Preview
              Obx(
                () => controller.logoImage.value != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(12.r),
                        child: Image.file(
                          controller.logoImage.value!,
                          height: 120.h,
                          width: 120.w,
                          fit: BoxFit.cover,
                        ),
                      )
                    : const SizedBox.shrink(),
              ),

              24.verticalSpace,

              // Submit Button
              Obx(
                () => controller.isLoading.value
                    ? const Center(child: CircularProgressIndicator())
                    : FilledButton(
                        onPressed: controller.selectedPlan.isEmpty
                            ? null
                            : controller.submitForm,
                        child: const Text("Submit"),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
