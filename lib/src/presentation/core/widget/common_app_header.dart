// ignore_for_file: deprecated_member_use

import 'package:bhakti_bhav/l10n/app_localizations.dart';
import 'package:bhakti_bhav/src/application/auth/auth_controller.dart';
import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class CommonAppHeader extends StatelessWidget {
  const CommonAppHeader({super.key, this.calledFrom, this.title});
  final String? calledFrom;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find<AuthController>();
    return Column(
      children: [
        Container(
          height: 50.h,
          padding: EdgeInsets.symmetric(horizontal: 12.sp),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColor.gradient1, AppColor.gradient2],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(15.r),
            // border: Border.all(color: AppColor.borderColor, width: 1.h),
          ),
          child: Row(
            children: [
              calledFrom != 'home'
                  ? InkWell(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: const Icon(
                        Icons.arrow_back_ios,
                        color: AppColor.mahroonColor,
                      ),
                    )
                  : const SizedBox(),
              InkWell(
                onTap: () {
                  // Handle more options
                  debugPrint('Menu icon tapped');
                  Get.offAllNamed(Routes.home);
                },
                child: Text(
                  AppLocalizations.of(context)!.appTitle,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColor.mahroonColor,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Spacer(),
              // InkWell(
              //   onTap: () {
              //     // Handle more options
              //     debugPrint('notification icon tapped');
              //   },
              //   child: Icon(
              //     Icons.notifications_none,
              //     color: AppColor.mahroonColor,
              //   ),
              // ),
              // Gap(10.sp),
              InkWell(
                onTap: authController.isUserLoggedIn.value != false
                    ? () {
                        // Handle more options
                        debugPrint('Profile icon tapped');
                        Get.toNamed(Routes.subscriptionScreen);
                      }
                    : () {
                        // Handle more options
                        debugPrint('Profile icon tapped');
                        Get.toNamed(Routes.login);
                      },
                child: Icon(Icons.currency_rupee, color: AppColor.mahroonColor),
              ),
              Gap(10.sp),
              InkWell(
                onTap: authController.isUserLoggedIn.value != false
                    ? () {
                        // Handle more options
                        debugPrint('Profile icon tapped');
                        Get.toNamed(Routes.profile);
                      }
                    : () {
                        // Handle more options
                        debugPrint('Profile icon tapped');
                        Get.toNamed(Routes.login);
                      },
                child: Icon(Icons.person_outline, color: AppColor.mahroonColor),
              ),
            ],
          ),
        ),
        calledFrom != 'home'
            ? Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.sp),
                child: Container(
                  // height: 40.h,
                  // width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColor.lightOrange.withOpacity(0.6),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(15.r),
                      bottomRight: Radius.circular(15.r),
                    ),
                    border: Border(
                      bottom: BorderSide(
                        color: AppColor.boxBorderColor,
                        width: 2.h,
                      ),
                      left: BorderSide(
                        color: AppColor.boxBorderColor,
                        width: 2.h,
                      ),
                      right: BorderSide(
                        color: AppColor.boxBorderColor,
                        width: 2.h,
                      ),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 18.sp,
                      vertical: 5.sp,
                    ),
                    child: Text(
                      title ?? '',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColor.textColor,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              )
            : const SizedBox(),
      ],
    );
  }
}
