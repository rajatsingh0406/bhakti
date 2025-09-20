import 'package:bhakti_bhav/l10n/app_localizations.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class DanikPatraWidget extends StatelessWidget {
  const DanikPatraWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 40.sp),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.sp, vertical: 14.sp),
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColor.transparentColor,
          borderRadius: BorderRadius.circular(15.r),
          border: Border.all(color: AppColor.borderColor, width: 1.sp),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      '${AppLocalizations.of(context)!.day} :',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColor.black,
                        fontWeight: FontWeight.w400,
                        fontSize: 16.sp,
                      ),
                    ),
                    Gap(10.w),
                    Text(
                      AppLocalizations.of(context)!.saturday,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColor.black,
                        fontWeight: FontWeight.w400,
                        fontSize: 16.sp,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      '${AppLocalizations.of(context)!.nakshatra}:',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColor.black,
                        fontWeight: FontWeight.w400,
                        fontSize: 16.sp,
                      ),
                    ),
                    Gap(10.w),
                    Text(
                      AppLocalizations.of(context)!.vishakha,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColor.black,
                        fontWeight: FontWeight.w400,
                        fontSize: 16.sp,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      '${AppLocalizations.of(context)!.yoga}:',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColor.black,
                        fontWeight: FontWeight.w400,
                        fontSize: 16.sp,
                      ),
                    ),
                    Gap(10.w),
                    Text(
                      AppLocalizations.of(context)!.vyapat,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColor.black,
                        fontWeight: FontWeight.w400,
                        fontSize: 16.sp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            // Spacer(),
            // Gap(30.sp),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      '${AppLocalizations.of(context)!.date}:',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColor.black,
                        fontWeight: FontWeight.w400,
                        fontSize: 16.sp,
                      ),
                    ),
                    Gap(10.w),
                    Text(
                      AppLocalizations.of(context)!.saptami,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColor.black,
                        fontWeight: FontWeight.w400,
                        fontSize: 16.sp,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      '${AppLocalizations.of(context)!.karana}:',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColor.black,
                        fontWeight: FontWeight.w400,
                        fontSize: 16.sp,
                      ),
                    ),
                    Gap(10.w),
                    Text(
                      AppLocalizations.of(context)!.bav,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColor.black,
                        fontWeight: FontWeight.w400,
                        fontSize: 16.sp,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      '${AppLocalizations.of(context)!.zodiac}:',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColor.black,
                        fontWeight: FontWeight.w400,
                        fontSize: 16.sp,
                      ),
                    ),
                    Gap(10.w),
                    Text(
                      AppLocalizations.of(context)!.scorpio,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColor.black,
                        fontWeight: FontWeight.w400,
                        fontSize: 16.sp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
