import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateAfterDelay();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _navigateAfterDelay() {
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Get.toNamed(Routes.login);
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
                    vertical: 20.h,
                  ),
                  child: Image.asset('assets/images/splash2.png'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
