import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:plat/pages/profile/become_vendro_page.dart';
import 'package:plat/pages/profile/controller/profile_page_controller.dart';
import 'package:plat/screens/update_vendor_screen.dart';
import 'package:plat/screens/ChangePasswordScreen.dart';
import 'package:plat/theme/app_theme.dart';
import 'package:shimmer/shimmer.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());

    return Scaffold(
      appBar: AppBar(title: const Text('Profile'), centerTitle: true),
      body: RefreshIndicator(
        onRefresh: controller.fetchUserInfo,
        child: Obx(
          () => controller.isLoading.value
              ? _buildShimmerLoader(context)
              : SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.all(20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          Obx(
                            () => CircleAvatar(
                              radius: 60.r,
                              backgroundColor: AppTheme.turquoise,
                              backgroundImage:
                                  controller.user.value != null &&
                                      controller.user.value!.profilePicture !=
                                          null
                                  ? NetworkImage(
                                      controller.user.value!.profilePicture!,
                                    )
                                  : null,
                              child:
                                  controller.user.value == null ||
                                      controller.user.value!.profilePicture ==
                                          null
                                  ? Icon(Icons.person, color: Colors.white)
                                  : null,
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 4,
                            child: InkWell(
                              onTap: controller.updateProfileImage,
                              child: CircleAvatar(
                                radius: 18.r,
                                backgroundColor: Theme.of(context).primaryColor,
                                child: const Icon(
                                  Icons.edit,
                                  size: 18,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      20.verticalSpace,
                      Obx(
                        () => Text(
                          controller.user.value != null
                              ? controller.user.value!.email
                              : "user email",
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                      5.verticalSpace,
                      Obx(
                        () => Text(
                          controller.user.value != null
                              ? controller.user.value!.name
                              : "user name",
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
                        ),
                      ),
                      30.verticalSpace,

                      /// Account Section
                      _buildSectionHeader(context, "Account"),

                      controller.user.value != null &&
                              controller.user.value!.isVendor == false
                          ? _buildProfileOption(
                              context,
                              icon: Icons.store,
                              text: 'Become a Vendor',
                              onTap: () => Get.to(() => BecomeVendorPage()),
                            )
                          : SizedBox(),
                      _buildProfileOption(
                        context,
                        icon: Icons.edit,
                        text: 'Update Vendor Profile',
                        onTap: () => Get.to(() => const UpdateVendorScreen()),
                      ),

                      /// Security Section
                      20.verticalSpace,
                      _buildSectionHeader(context, "Security"),
                      _buildProfileOption(
                        context,
                        icon: Icons.lock,
                        text: 'Change Password',
                        onTap: () => Get.to(() => const ChangePasswordScreen()),
                      ),
                      _buildProfileOption(
                        context,
                        icon: Icons.logout,
                        text: 'Sign Out',
                        onTap: controller.logout,
                      ),

                      /// Settings Section
                      20.verticalSpace,
                      _buildSectionHeader(context, "Settings"),
                      _buildProfileOption(
                        context,
                        icon: Icons.language,
                        text: 'Language',
                        onTap: () =>
                            {}, //Get.to(() => const SelectLanguagePage()),
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildProfileOption(
    BuildContext context, {
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: EdgeInsets.only(bottom: 15.h),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child: ListTile(
        leading: Icon(icon),
        title: Text(text),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildShimmerLoader(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          children: [
            CircleAvatar(radius: 60.r, backgroundColor: Colors.white),
            20.verticalSpace,
            Container(height: 20.h, width: 120.w, color: Colors.white),
            10.verticalSpace,
            Container(height: 16.h, width: 200.w, color: Colors.white),
            40.verticalSpace,
            ...List.generate(
              5,
              (_) => Padding(
                padding: EdgeInsets.only(bottom: 15.h),
                child: Container(
                  height: 60.h,
                  width: double.infinity,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
