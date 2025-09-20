// ignore_for_file: deprecated_member_use

import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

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
                      // border: Border.all(
                      //   color: AppColor.mahroonColor,
                      //   width: 2.w,
                      // ),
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
                        Gap(10.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          spacing: 10,
                          children: List.generate(
                            4,
                            (index) => SizedBox(
                              width: 40,
                              height: 40,
                              child: TextField(
                                textAlign: TextAlign.center,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(1),
                                ],
                                decoration: InputDecoration(
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                      color: Colors.red,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                      color: Colors.red,
                                      width: 2,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
}
