import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:plat/pages/auth/forget_password/controllers/otp_verify_controller.dart';
import 'package:plat/theme/app_theme.dart';

class OtpVerifyPage extends StatelessWidget {
  const OtpVerifyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map<String, dynamic>? ?? {};
    final email = args['email'] as String? ?? '';
    final controller = Get.put(OtpVerifyController(email));
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Verify OTP')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Enter the OTP code',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                'We sent a one-time code to $email. Enter it below to continue.',
                style: theme.textTheme.bodyMedium,
              ),
              SizedBox(height: 24.h),

              TextFormField(
                keyboardType: TextInputType.number,
                maxLength: 6,
                onChanged: (v) => controller.otp.value = v,
                decoration: InputDecoration(
                  labelText: 'OTP Code',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
              ),

              SizedBox(height: 16.h),

              Obx(
                () => SizedBox(
                  width: double.infinity,
                  height: 50.h,
                  child: FilledButton(
                    onPressed: controller.isLoading.value
                        ? null
                        : controller.verifyOtp,
                    child: controller.isLoading.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text('Verify'),
                  ),
                ),
              ),

              SizedBox(height: 12.h),

              Center(
                child: TextButton(
                  onPressed: controller.isLoading.value
                      ? null
                      : controller.resendOtp,
                  child: Text(
                    'Resend code',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppTheme.turquoise,
                    ),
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
