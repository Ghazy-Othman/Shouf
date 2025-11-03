import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:plat/pages/onboarding/controller/onboarding_controller.dart';

class OnboardingPage extends StatelessWidget {
  OnboardingPage({super.key});

  final OnboardingController controller = Get.put(OnboardingController());
  final PageController pageController = PageController();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: pageController,
                itemCount: controller.items.length,
                onPageChanged: (index) {
                  controller.pageIndex.value = index;
                },
                itemBuilder: (context, index) {
                  final item = controller.items[index];
                  return Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 24.w,
                      vertical: 16.h,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 260.h,
                          child: Lottie.asset(item.asset, fit: BoxFit.contain),
                        ),
                        SizedBox(height: 20.h),
                        Text(
                          item.title,
                          style: theme.textTheme.headlineMedium,
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 12.h),
                        Text(
                          item.subtitle,
                          style: theme.textTheme.bodyMedium,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // dots & controls
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
              child: Column(
                children: [
                  Obx(() {
                    final idx = controller.pageIndex.value;
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(controller.items.length, (i) {
                        final selected = i == idx;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          margin: EdgeInsets.symmetric(horizontal: 6.w),
                          width: selected ? 26.w : 10.w,
                          height: 8.h,
                          decoration: BoxDecoration(
                            color: selected
                                ? theme.primaryColor
                                : Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                        );
                      }),
                    );
                  }),

                  SizedBox(height: 16.h),

                  Row(
                    children: [
                      TextButton(
                        onPressed: () async {
                          await controller.completeOnboarding();
                        },
                        child: Text(
                          'Skip',
                          style: TextStyle(color: theme.primaryColor),
                        ),
                      ),
                      const Spacer(),
                      Obx(() {
                        final idx = controller.pageIndex.value;
                        final last = idx == controller.items.length - 1;
                        return FilledButton(
                          onPressed: () {
                            if (last) {
                              controller.completeOnboarding();
                            } else {
                              pageController.animateToPage(
                                idx + 1,
                                duration: const Duration(milliseconds: 400),
                                curve: Curves.easeInOut,
                              );
                            }
                          },
                          child: Text(last ? 'Get Started' : 'Next'),
                        );
                      }),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
