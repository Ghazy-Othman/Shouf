import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:plat/pages/main_page/main_page.dart';
import 'package:plat/pages/profile/become_vendro_page.dart';

class VendorChoicePage extends StatelessWidget {
  const VendorChoicePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          children: [
            const Spacer(),

            /// Illustration
            // Center(
            //   child: Image.asset(
            //     "assets/images/vendor.png", // 🔹 replace with your vendor image
            //     height: 200.h,
            //     fit: BoxFit.contain,
            //   ),
            // ),

            30.verticalSpace,

            Text(
              "Would you like to become a vendor now?",
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall?.copyWith(
                color: theme.primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),

            const Spacer(),

            /// Buttons
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ElevatedButton(
                  onPressed: () => Get.offAll(() => MainPage()),
                  child: const Text("Skip for now"),
                ),
                12.verticalSpace,
                FilledButton(
                  onPressed: () => Get.to(() => const BecomeVendorPage()),
                  child: const Text("Continue"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
