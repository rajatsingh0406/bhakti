// ignore_for_file: deprecated_member_use

import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/card_blur_widget.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_cache_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CommonImageTextBox extends StatelessWidget {
  const CommonImageTextBox({
    super.key,
    required this.imageUrl,
    required this.hindiTitle,
    required this.englishTitle,
    this.onTap,
    this.isPaid,
  });
  final String imageUrl;
  final String hindiTitle;
  final String englishTitle;
  final VoidCallback? onTap;
  final String? isPaid;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Stack(
        children: [
          CustomCacheImage(
            imageUrl: imageUrl,
            height: 150.h,
            borderRadius: BorderRadius.circular(10.r),
          ),
          Positioned(
            right: 0,
            left: 0,
            bottom: 10.h,
            child: Container(
              padding: EdgeInsets.all(12.sp),
              margin: EdgeInsets.symmetric(horizontal: 5.sp),
              decoration: BoxDecoration(
                color: AppColor.white.withOpacity(0.80),
                borderRadius: BorderRadius.circular(10.r),
                // boxShadow: [
                //   BoxShadow(
                //     color: Colors.grey.withOpacity(0.5),
                //     spreadRadius: 2,
                //     blurRadius: 5,
                //     offset: const Offset(0, 3), // changes position of shadow
                //   ),
                // ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    hindiTitle,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColor.textColor,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    englishTitle,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColor.textColor,
                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if(isPaid != 'free')
           CardBlurWidget()
        ],
      ),
    );
  }
}
