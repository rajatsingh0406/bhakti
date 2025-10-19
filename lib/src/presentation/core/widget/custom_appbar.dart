// ignore_for_file: deprecated_member_use

import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class CustomAppbar extends StatelessWidget {
  const CustomAppbar({
    super.key,
    this.calledFrom,
    this.titleHindi,
    this.titleEnglish,
    this.title,
    required this.isHindi,
    required this.onToggleLanguage,
    required this.onResetFont,
    required this.onIncreaseFont,
  });
  final String? calledFrom;
  final String? titleHindi;
  final String? titleEnglish;
  final String? title;
  final bool isHindi;
  final VoidCallback onToggleLanguage;
  final VoidCallback onResetFont;
  final VoidCallback onIncreaseFont;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 50.h,
          padding: EdgeInsets.symmetric(horizontal: 12.sp),
          decoration: BoxDecoration(
            color: AppColor.boxColor.withOpacity(0.9),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Row(
            children: [
              InkWell(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: const Icon(
                  Icons.arrow_back_ios,
                  color: AppColor.mahroonColor,
                ),
              ),
              // Expanded(
              //   child: Text(
              //     '${titleHindi ?? ''} (${titleEnglish ?? ''})',
              //     style: Theme.of(context).textTheme.titleLarge?.copyWith(
              //       color: AppColor.mahroonColor,
              //       fontSize: 16.sp,
              //       fontWeight: FontWeight.w500,
              //     ),
              //   ),
              // ),
              Text(
                title ?? '',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColor.textColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              // Padding(
              //   padding: EdgeInsets.symmetric(vertical: 5.sp),
              //   child: Column(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //       Text(
              //         titleHindi ?? '',
              //         maxLines: 1,
              //         overflow: TextOverflow.ellipsis,
              //         style: Theme.of(context).textTheme.titleLarge?.copyWith(
              //           color: AppColor.mahroonColor,
              //           fontSize: 16.sp,
              //           fontWeight: FontWeight.w500,
              //         ),
              //       ),

              //       Text(
              //         "(${titleEnglish ?? ''})",
              //         maxLines: 1,
              //         overflow: TextOverflow.ellipsis,
              //         style: Theme.of(context).textTheme.titleLarge?.copyWith(
              //           color: AppColor.mahroonColor,
              //           fontSize: 14.sp,
              //           fontWeight: FontWeight.w500,
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
              const Spacer(),
              calledFrom == 'mantra'
                  ? const SizedBox()
                  : InkWell(
                      onTap: onToggleLanguage,
                      child: _buildBox(isHindi ? "En" : "हिं"),
                    ),
              Gap(10.sp),
              InkWell(onTap: onResetFont, child: _buildBox("A")),
              Gap(10.sp),
              InkWell(onTap: onIncreaseFont, child: _buildBox("A+")),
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
                    // color: AppColor.boxColor.withOpacity(0.6),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(15.r),
                      bottomRight: Radius.circular(15.r),
                    ),
                    border: Border(
                      bottom: BorderSide(
                        color: AppColor.boxBorderColor,
                        // width: 2.h,
                      ),
                      left: BorderSide(
                        color: AppColor.boxBorderColor,
                        // width: 2.h,
                      ),
                      right: BorderSide(
                        color: AppColor.boxBorderColor,
                        // width: 2.h,
                      ),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 18.sp,
                      vertical: 5.sp,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          titleHindi ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                color: AppColor.mahroonColor,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                              ),
                        ),

                        Text(
                          "(${titleEnglish ?? ''})",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                color: AppColor.mahroonColor,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                      ],
                    ),
                  ),
                  // Padding(
                  //   padding: EdgeInsets.symmetric(
                  //     horizontal: 18.sp,
                  //     vertical: 5.sp,
                  //   ),
                  //   child: Text(
                  //     title ?? '',
                  //     style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  //       color: AppColor.textColor,
                  //       fontSize: 16.sp,
                  //       fontWeight: FontWeight.w400,
                  //     ),
                  //   ),
                  // ),
                ),
              )
            : const SizedBox(),
      ],
    );
  }

  Widget _buildBox(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        border: Border.all(color: AppColor.mahroonColor),
        borderRadius: BorderRadius.circular(8.r),
        // color: Colors.white,
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 14.sp, color: Colors.brown[800]),
      ),
    );
  }
}
