import 'package:bhakti_bhav/l10n/app_localizations.dart';
import 'package:bhakti_bhav/src/application/home/home_controller.dart';
import 'package:bhakti_bhav/src/core/utils/logger.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class DanikPatraWidget extends StatelessWidget {
  const DanikPatraWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController homeController = Get.find<HomeController>();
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
        child: FutureBuilder(
          future: homeController.fetchDailyPanchangData(),
          builder: (context, asyncSnapshot) {
            if (asyncSnapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (asyncSnapshot.hasError) {
              return Center(child: Text('Error: ${asyncSnapshot.error}'));
            } else if (!asyncSnapshot.hasData) {
              return Center(child: Text('No Panchang data available'));
            } else {
              final panchang = asyncSnapshot.data?.data;
              Logger.log('Daily Panchang Data: $panchang');
              Logger.log('Vaar: ${panchang?.vaar?.hi}');
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            '${AppLocalizations.of(context)!.tithi}:',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: AppColor.black,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 16.sp,
                                ),
                          ),
                          Gap(5.w),
                          Text(
                            panchang?.tithi?.hi ?? '',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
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
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: AppColor.black,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 16.sp,
                                ),
                          ),
                          Gap(10.w),
                          Text(
                            panchang?.nakshatra?.hi ?? '',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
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
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: AppColor.black,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 16.sp,
                                ),
                          ),
                          Gap(10.w),
                          Text(
                            panchang?.karana?.hi ?? '',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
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
                            '${AppLocalizations.of(context)!.paksha}:',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: AppColor.black,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 16.sp,
                                ),
                          ),
                          Gap(10.w),
                          Text(
                            panchang?.paksha?.hi ?? '',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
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
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: AppColor.black,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 16.sp,
                                ),
                          ),
                          Gap(10.w),
                          Text(
                            panchang?.yoga?.hi ?? '',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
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
                            '${AppLocalizations.of(context)!.bav}:',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: AppColor.black,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 16.sp,
                                ),
                          ),
                          Gap(10.w),
                          Text(
                            panchang?.vaar?.hi ?? '',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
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
              );
            }
          },
        ),
      ),
    );
  }
}
