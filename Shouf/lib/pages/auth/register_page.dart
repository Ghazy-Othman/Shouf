import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:plat/pages/auth/controller/register_page_controller.dart';
import 'package:plat/pages/auth/login_page.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RegisterController());
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Register"), centerTitle: true),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// Avatar Picker
              Obx(
                () => GestureDetector(
                  onTap: controller.pickAvatar,
                  child: CircleAvatar(
                    radius: 50.r,
                    backgroundColor: theme.primaryColor,
                    backgroundImage: controller.avatar.value != null
                        ? FileImage(controller.avatar.value!)
                        : null,
                    child: controller.avatar.value == null
                        ? Icon(
                            Icons.camera_alt,
                            size: 32.sp,
                            color: Colors.white,
                          )
                        : null,
                  ),
                ),
              ),
              20.verticalSpace,

              /// Name
              TextField(
                controller: controller.nameController,
                decoration: InputDecoration(
                  labelText: "Name",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
              ),
              20.verticalSpace,

              /// Email
              TextField(
                controller: controller.emailController,
                decoration: InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
              ),
              20.verticalSpace,

              /// Password
              TextField(
                controller: controller.passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
              ),
              30.verticalSpace,

              /// Register Button
              Obx(
                () => controller.isLoading.value
                    ? const CircularProgressIndicator()
                    : SizedBox(
                        width: double.infinity,
                        height: 50.h,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: theme.primaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                          ),
                          onPressed: controller.register,
                          child: Text(
                            "Register",
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
              ),

              20.verticalSpace,

              /// Redirect to login
              TextButton(
                onPressed: () => Get.off(() => LoginPage()),
                child: Text(
                  "Already have an account? Log in",
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.primaryColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
