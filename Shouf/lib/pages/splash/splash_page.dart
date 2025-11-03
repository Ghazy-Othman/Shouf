import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:plat/pages/splash/controller/splash_page_controller.dart';
import 'package:plat/theme/app_theme.dart';

class SplashPage extends StatelessWidget {
  SplashPage({super.key});

  final SplashController controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    //
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppTheme.mysticForestGradient,
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Lottie animation for "Shouf" text
                SizedBox(
                  width: 220.w,
                  height: 220.w,
                  child: Lottie.asset(
                    'assets/lottie/shouf.json',
                    fit: BoxFit.contain,
                    repeat: false,
                    onLoaded: (composition) {
                      final int ms = composition.duration.inMilliseconds;
                      Future.delayed(Duration(milliseconds: ms + 300), () {
                        controller.routeNext();
                      });
                    },
                  ),
                ),

                SizedBox(height: 16.h),

                Text(
                  'Shouf',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 8.h),

                Text(
                  'Discover & publish local ads',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: Colors.white70),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
