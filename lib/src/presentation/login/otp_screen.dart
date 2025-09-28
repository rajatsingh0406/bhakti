import 'package:bhakti_bhav/src/application/home/home_controller.dart';
import 'package:bhakti_bhav/src/core/router/routes.dart';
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

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    Future.delayed(const Duration(seconds: 1), () {
      if (secondsRemaining > 0) {
        setState(() {
          secondsRemaining--;
        });
        startTimer();
      } else {
        setState(() {
          enableResend = true;
        });
      }
    });
  }

  final pinController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final HomeController homeController = Get.find<HomeController>();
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
                      mainAxisAlignment:
                          MainAxisAlignment.center, // vertical center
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
                                'Verify OTP',
                                style: Theme.of(context).textTheme.headlineSmall
                                    ?.copyWith(
                                      color: AppColor.textColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                              Text(
                                'We\'ve sent a code 9999999999',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      color: AppColor.textColor,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12.sp,
                                    ),
                              ),
                              // Gap(10.h),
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
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  GestureDetector(
                                    onTap: enableResend
                                        ? () {
                                            setState(() {
                                              secondsRemaining = 20;
                                              enableResend = false;
                                              startTimer();
                                            });
                                          }
                                        : null,
                                    child: Text(
                                      "Resend OTP",
                                      style: TextStyle(
                                        color: enableResend
                                            ? Colors.red
                                            : Colors.grey,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    "${secondsRemaining}s",
                                    style: const TextStyle(color: Colors.red),
                                  ),
                                ],
                              ),
                              Gap(20.h),
                              SizedBox(
                                width: double.infinity,
                                height: 45.h,
                                child: ElevatedButton(
                                  onPressed: () {
                                    if (pinController.text.isNotEmpty) {
                                      homeController.setLoggedIn(true);

                                      Get.toNamed(Routes.subscriptionScreen);
                                    } else {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Please enter otp number',
                                          ),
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
