import 'package:bhakti_bhav/l10n/app_localizations.dart';
import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    // _authController = Get.find<AuthController>();
    // _navigateAfterDelay();
  }

  void _navigateAfterDelay() {
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Get.toNamed(Routes.otp);
      }
    });
  }

  final phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColor.white,
      body: Container(
        width: screenWidth,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/newImages/splash_bg.png'),
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              // mainAxisSize: MainAxisSize.min,
              children: [
                // Gap(70.h),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(top: 180.h),
                    child: Image.asset(
                      'assets/images/bhakti_logo.png',
                      width: 150.w,
                      height: 150.h,
                    ),
                  ),
                ),
                // SizedBox(height: 90.h),
                // Spacer(),
                Gap(70.h),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 40.w,
                    vertical: 30.h,
                  ),
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      horizontal: 40.sp,
                      vertical: 30.sp,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      color: AppColor.lightOrange.withOpacity(0.5),
                      boxShadow: [
                        BoxShadow(
                          color: AppColor.white.withOpacity(0.6),
                          spreadRadius: 2,
                          blurRadius: 5,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Sign In',
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(
                                color: AppColor.textColor,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        Text(
                          'Enter your Phone Number',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: AppColor.textColor,
                                fontWeight: FontWeight.w600,
                                fontSize: 16.sp,
                              ),
                        ),

                        Gap(10.h),
                        SizedBox(
                          height: 45.h,
                          child: TextFormField(
                            controller: phoneController,
                            keyboardType: TextInputType.phone,
                            decoration: InputDecoration(
                              hintText: 'Enter Phone Number',
                              hintStyle: TextStyle(
                                color: AppColor.textColor.withOpacity(0.6),
                                fontSize: 14.sp,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide:
                                    BorderSide(color: AppColor.textColor),
                                    borderRadius: BorderRadius.circular(10.r)
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide:
                                    BorderSide(color: AppColor.textColor),
                                    borderRadius: BorderRadius.circular(10.r)
                              ),
                            ),
                          ),
                        ),


                        // Gap(10.h),
                        Gap(10.h),
                        SizedBox(
                          width: double.infinity,
                          height: 45.h,
                          child: ElevatedButton(
                            onPressed: () {
                              if (phoneController.text.isNotEmpty) {
                                Get.toNamed(Routes.otp);
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Please enter phone number'),
                                  ),
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColor.mahroonColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                            ),
                            child: Text(
                              'Send Otp',
                              style: TextStyle(
                                color: AppColor.white,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    // Don't dispose controllers here as they're managed by AuthController
    super.dispose();
  }
}
