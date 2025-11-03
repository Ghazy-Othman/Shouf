//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:plat/pages/home_page/home_page.dart';
import 'package:plat/pages/main_page/controller/main_page_controller.dart';
import 'package:plat/pages/my_ads_tab/my_ads_tab.dart';
import 'package:plat/pages/profile/profile_page.dart';
import 'package:plat/pages/vendors_tab/vendors_tab.dart';

class MainPage extends StatelessWidget {
  MainPage({super.key});

  final List<Widget> _screens = [HomePage(), VendorsTab(), MyAdsTab(), ProfilePage()];
  final MainController controller = Get.put(MainController());

  @override
  Widget build(BuildContext context) {
    //
    final primaryColor = Theme.of(context).primaryColor;
    final inactiveColor =  Colors.grey;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        //
        body: Obx(() {
          final idx = controller.selectedIndex.value;
          return IndexedStack(index: idx, children: _screens);
        }),

        bottomNavigationBar: BottomAppBar(
          elevation: 8,
          child: SizedBox(
            height: 60.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // Home tab
                Obx(() {
                  final isActive = controller.selectedIndex.value == 0;
                  return IconButton(
                    icon: Icon(
                      Icons.home,
                      size: 28.sp,
                      color: isActive ? primaryColor : inactiveColor,
                    ),
                    onPressed: () => controller.changeIndex(0),
                    tooltip: 'Home',
                  );
                }),

                // Spacer in center
                SizedBox(width: 16.w),

                // Friends tab
                Obx(() {
                  final isActive = controller.selectedIndex.value == 1;
                  return IconButton(
                    icon: Icon(
                      Icons.group,
                      size: 28.sp,
                      color: isActive ? primaryColor : inactiveColor,
                    ),
                    onPressed: () => controller.changeIndex(1),
                    tooltip: 'Friends',
                  );
                }),
                SizedBox(width: 16.w),

                // Friends tab
                Obx(() {
                  final isActive = controller.selectedIndex.value == 2;
                  return IconButton(
                    icon: Icon(
                      Icons.padding,
                      size: 28.sp,
                      color: isActive ? primaryColor : inactiveColor,
                    ),
                    onPressed: () => controller.changeIndex(2),
                    tooltip: 'My Ads',
                  );
                }),
                // Spacer in center
                SizedBox(width: 16.w),

                // Profile tab
                Obx(() {
                  final isActive = controller.selectedIndex.value == 3;
                  return IconButton(
                    icon: Icon(
                      Icons.person,
                      size: 28.sp,
                      color: isActive ? primaryColor : inactiveColor,
                    ),
                    onPressed: () => controller.changeIndex(3),
                    tooltip: 'Profile',
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
