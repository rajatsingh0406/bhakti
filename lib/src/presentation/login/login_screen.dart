// ignore_for_file: deprecated_member_use
import 'package:bhakti_bhav/src/application/auth/auth_controller.dart';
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
  // final _formKey = GlobalKey<FormState>();
  final phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find<AuthController>();
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/newImages/splash_bg.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 24.w,
                      vertical: 24.h,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Gap(250.h),
                        Image.asset(
                          'assets/images/bhakti_logo.png',
                          width: 150.w,
                          height: 150.h,
                        ),
                        Gap(50.h),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                            horizontal: 40.sp,
                            vertical: 30.sp,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            color: AppColor.lightOrange.withOpacity(0.6),
                            border: Border.all(
                              color: AppColor.borderColor,
                              width: 0.2.sp,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                spreadRadius: 0,
                                blurRadius: 20,
                                offset: const Offset(0, 4),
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
                                height: 50.h,
                                child: TextFormField(
                                  controller: phoneController,
                                  keyboardType: TextInputType.phone,
                                  decoration: InputDecoration(
                                    hintText: 'Enter Phone Number',
                                    prefixText: '+91 ',
                                    prefixStyle: TextStyle(
                                      color: AppColor.black,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                    ),

                                    hintStyle: TextStyle(
                                      color: AppColor.textColor.withOpacity(
                                        0.6,
                                      ),
                                      fontSize: 14.sp,
                                    ),
                                    counterText: '',
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: AppColor.textColor,
                                      ),
                                      borderRadius: BorderRadius.circular(10.r),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: AppColor.textColor,
                                      ),
                                      borderRadius: BorderRadius.circular(10.r),
                                    ),
                                  ),
                                  maxLength: 10,
                                  onChanged: (value) {
                                    String digitsOnly = value.replaceAll(
                                      RegExp(r'[^0-9]'),
                                      '',
                                    );
                                    if (digitsOnly.length <= 10) {
                                      if (digitsOnly != value) {
                                        phoneController
                                            .value = TextEditingValue(
                                          text: digitsOnly,
                                          selection: TextSelection.collapsed(
                                            offset: digitsOnly.length,
                                          ),
                                        );
                                      }
                                    }
                                  },
                                ),
                              ),
                              Gap(10.h),
                              SizedBox(
                                width: double.infinity,
                                height: 45.h,
                                child: ElevatedButton(
                                  onPressed: () {
                                    final phoneNumber = phoneController.text
                                        .trim();

                                    // ✅ Comprehensive validation
                                    if (phoneNumber.isEmpty) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            'Please enter phone number',
                                          ),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                      return;
                                    }

                                    if (phoneNumber.length != 10) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            'Phone number must be exactly 10 digits',
                                          ),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                      return;
                                    }

                                    if (!RegExp(
                                      r'^[0-9]+$',
                                    ).hasMatch(phoneNumber)) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            'Phone number can only contain digits',
                                          ),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                      return;
                                    }

                                    // ✅ Validate Indian mobile number format (starts with 6-9)
                                    if (!phoneNumber.startsWith(
                                      RegExp(r'[6-9]'),
                                    )) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            'Please enter a valid Indian mobile number',
                                          ),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                      return;
                                    }

                                    // ✅ Send only the 10-digit number (no +91)
                                    debugPrint(
                                      'Sending phone number: $phoneNumber',
                                    ); // For debugging
                                    authController.generateOtp(phoneNumber);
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
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
