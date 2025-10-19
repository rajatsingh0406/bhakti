import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class CommonTwoButtonWidget extends StatelessWidget {
  const CommonTwoButtonWidget({
    super.key,
    required this.firstText,
    required this.secondText,
    required this.onFirstTap,
    required this.onSecondTap,
    this.audioUrl,
  });
  final String firstText;
  final String secondText;
  final VoidCallback onFirstTap;
  final VoidCallback onSecondTap;
  final String? audioUrl;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30.sp, vertical: 25.sp),
      child: Row(
        // mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: InkWell(
              onTap: onFirstTap,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 10.sp,
                  vertical: 10.sp,
                ),
                // width: 130.w,
                decoration: BoxDecoration(
                  color: AppColor.mahroonColor,
                  borderRadius: BorderRadius.circular(30.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/newAssets/share_icon.png',
                      width: 20.w,
                      height: 20.h,
                      color: AppColor.white,
                    ),
                    Gap(5.sp),
                    Text(
                      firstText,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColor.white,
                        fontSize: 14.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Gap(10.h),
        audioUrl!.isNotEmpty ? Expanded(
            child: InkWell(
              onTap: onSecondTap,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 10.sp,
                  vertical: 10.sp,
                ),
                // width: 140.w,
                decoration: BoxDecoration(
                  color: AppColor.mahroonColor,
                  borderRadius: BorderRadius.circular(30.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Icon(Icons.music_note, color: AppColor.white),
                    Image.asset(
                      'assets/newAssets/music_icon.png',
                      width: 20.w,
                      height: 20.h,
                      color: AppColor.white,
                    ),
                    Gap(5.sp),
                    Text(
                      secondText,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColor.white,
                        fontSize: 14.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ) : SizedBox.shrink(),
        ],
      ),
    );
  }
}
