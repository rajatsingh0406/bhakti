// ignore_for_file: deprecated_member_use

import 'package:bhakti_bhav/l10n/app_localizations.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppHeader extends StatelessWidget {
  const CustomAppHeader({super.key, this.calledFrom, this.title});
  final String? calledFrom;
  final String? title;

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
              Text(
                title ?? '',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColor.mahroonColor,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              Text(
                AppLocalizations.of(context)!.appTitle,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColor.mahroonColor,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        // calledFrom != 'home'
        //     ? Padding(
        //         padding: EdgeInsets.symmetric(horizontal: 0.sp),
        //         child: Container(
        //           // height: 40.h,
        //           // width: double.infinity,
        //           decoration: BoxDecoration(
        //             color: AppColor.boxColor.withOpacity(0.6),
        //             borderRadius: BorderRadius.only(
        //               bottomLeft: Radius.circular(15.r),
        //               bottomRight: Radius.circular(15.r),
        //             ),
        //             border: Border(
        //               bottom: BorderSide(
        //                 color: AppColor.boxBorderColor,
        //                 width: 2.h,
        //               ),
        //               left: BorderSide(
        //                 color: AppColor.boxBorderColor,
        //                 width: 2.h,
        //               ),
        //               right: BorderSide(
        //                 color: AppColor.boxBorderColor,
        //                 width: 2.h,
        //               ),
        //             ),
        //           ),
        //           child: Padding(
        //             padding: EdgeInsets.symmetric(
        //               horizontal: 18.sp,
        //               vertical: 5.sp,
        //             ),
        //             child: Text(
        //               title ?? '',
        //               style: Theme.of(context).textTheme.bodyMedium?.copyWith(
        //                 color: AppColor.black,
        //                 fontSize: 16.sp,
        //                 fontWeight: FontWeight.w400,
        //               ),
        //             ),
        //           ),
        //         ),
        //       )
        //     : const SizedBox(),
      ],
    );
  }
}


class JapMalaAppHeader extends StatelessWidget {
  const JapMalaAppHeader({super.key, this.calledFrom, this.title});
  final String? calledFrom;
  final String? title;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50.h,
      padding: EdgeInsets.symmetric(horizontal: 12.sp),
      decoration: BoxDecoration(
        color: AppColor.boxColor.withOpacity(0.9),
        borderRadius: BorderRadius.circular(8.r),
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
          Text(
            title ?? '',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppColor.mahroonColor,
              fontSize: 18.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
