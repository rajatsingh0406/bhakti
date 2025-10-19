import 'dart:async';
import 'package:bhakti_bhav/src/application/auth/auth_controller.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  int secondsRemaining = 20;
  bool enableResend = false;
  Timer? _timer; // ✅ Add timer variable to track it
  final pinController = TextEditingController();

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    secondsRemaining = 20; // Reset counter
    enableResend = false;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      setState(() {
        if (secondsRemaining > 0) {
          secondsRemaining--;
        } else {
          enableResend = true;
          timer.cancel(); // ✅ Cancel timer when done
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find<AuthController>();

    // Get arguments passed from previous screen
    final args = Get.arguments as Map<String, dynamic>? ?? {};
    final phoneNumber = args['phoneNumber'] ?? '';

    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/newImages/splash_bg.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: LayoutBuilder(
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
                                'Verify OTP',
                                style: Theme.of(context).textTheme.headlineSmall
                                    ?.copyWith(
                                      color: AppColor.textColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                              Text(
                                'We\'ve sent a code to +91 $phoneNumber', // Show phone number
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      color: AppColor.textColor,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12.sp,
                                    ),
                              ),
                              Gap(20.h),
                              Pinput(
                                controller: pinController,
                                length: 4,
                                defaultPinTheme: PinTheme(
                                  width: 40.sp,
                                  height: 40.sp,
                                  textStyle: TextStyle(
                                    fontSize: 20.sp,
                                    color: AppColor.textColor,
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                        color: AppColor.textColor,
                                        width: 2.w,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Gap(10.h),
                              // Resend OTP section
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Didn't receive the code? ",
                                    style: TextStyle(
                                      color: AppColor.textColor,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                  if (enableResend)
                                    InkWell(
                                      onTap: () {
                                        // Resend OTP
                                        authController.generateOtp(phoneNumber);
                                        startTimer(); // Restart timer
                                      },
                                      child: Text(
                                        'Resend OTP',
                                        style: TextStyle(
                                          color: AppColor.mahroonColor,
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.bold,
                                          decoration: TextDecoration.underline,
                                        ),
                                      ),
                                    )
                                  else
                                    Text(
                                      'Resend in ${secondsRemaining}s',
                                      style: TextStyle(
                                        color: AppColor.grey,
                                        fontSize: 12.sp,
                                      ),
                                    ),
                                ],
                              ),
                              Gap(20.h),
                              SizedBox(
                                width: double.infinity,
                                height: 45.h,
                                child: ElevatedButton(
                                  onPressed: () async {
                                    if (pinController.text.isNotEmpty &&
                                        pinController.text.length == 4) {
                                      // Verify OTP
                                      await authController.verifyOtp(pinController.text);
                                    } else {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            'Please enter valid 4-digit OTP',
                                          ),
                                          backgroundColor: Colors.red,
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
                                    'Verify OTP',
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
    _timer?.cancel();
    pinController.dispose();
    super.dispose();
  }
}
