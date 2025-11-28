import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:sida_internship_task/core/app_colors.dart';
import 'package:sida_internship_task/screens/otp_screen.dart';
import 'package:sida_internship_task/widgets/custom_text_field.dart';

final passwordVisibilityProvider = StateProvider<bool>((ref) => true);

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isPasswordHidden = ref.watch(passwordVisibilityProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 250.h,
                width: double.infinity,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.lightBlue,
                ),
                child: Icon(Icons.image_outlined,
                    size: 60.sp, color: AppColors.primaryBlue.withOpacity(0.5)),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  children: [
                    SizedBox(height: 30.h),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Welcome!",
                        style: TextStyle(
                          fontSize: 28.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textBlack,
                        ),
                      ),
                    ),
                    SizedBox(height: 24.h),
                    const CustomTextField(hintText: "Email Address"),
                    SizedBox(height: 16.h),
                    CustomTextField(
                      hintText: "Password",
                      isPassword: true,
                      isObscure: isPasswordHidden,
                      onToggleVisibility: () {
                        ref.read(passwordVisibilityProvider.notifier).state =
                            !isPasswordHidden;
                      },
                    ),
                    SizedBox(height: 12.h),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          "Forgot password?",
                          style: TextStyle(
                            color: AppColors.primaryBlue,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 24.h),
                    SizedBox(
                      width: double.infinity,
                      height: 56.h,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const OtpScreen()));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryBlue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          "Login",
                          style: TextStyle(
                              fontSize: 16.sp,
                              color: Colors.white,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Not a member? ",
                            style: TextStyle(
                                color: AppColors.textGrey, fontSize: 14.sp)),
                        Text(
                          "Register now",
                          style: TextStyle(
                              color: AppColors.primaryBlue,
                              fontWeight: FontWeight.bold,
                              fontSize: 14.sp),
                        ),
                      ],
                    ),
                    SizedBox(height: 40.h),
                    Row(
                      children: [
                        const Expanded(
                            child: Divider(color: AppColors.borderGrey)),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10.w),
                          child: Text("Or continue with",
                              style: TextStyle(
                                  color: AppColors.textGrey, fontSize: 12.sp)),
                        ),
                        const Expanded(
                            child: Divider(color: AppColors.borderGrey)),
                      ],
                    ),
                    SizedBox(height: 24.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildSocialButton(Colors.red, FontAwesomeIcons.google),
                        SizedBox(width: 20.w),
                        _buildSocialButton(
                            Colors.black, FontAwesomeIcons.apple),
                        SizedBox(width: 20.w),
                        _buildSocialButton(const Color(0xFF1877F2),
                            FontAwesomeIcons.facebookF),
                      ],
                    ),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialButton(Color color, IconData icon) {
    return Container(
      height: 50.h,
      width: 50.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
      child: FaIcon(
        icon,
        color: Colors.white,
        size: 20.sp,
      ),
    );
  }
}
