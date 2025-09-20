import 'package:bhakti_bhav/src/data/model/home/panchang_calendar_model.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/helper/helper.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_app_header.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_cache_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class CalendarDetailScreen extends StatelessWidget {
  const CalendarDetailScreen({super.key, required this.panchang});
  final PanchangCalendarModel panchang;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/newAssets/background.png'),
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  CustomAppHeader(
                    title: '${panchang.month?['hi']} (${panchang.year})',
                  ),
                  // Center(child: Text('Calendar Detail Screen')),
                  Gap(30.h),
                  Text(
                    '${panchang.month?['hi']} (${panchang.month?['en']})',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColor.black,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Gap(20.h),
                  AspectRatio(
                    aspectRatio: 2 / 3,
                    child: CustomCacheImage(
                      imageUrl: panchang.calendarImageUrl ?? '',
                    ),
                  ),
                  // Image.asset(panchang.calendarImageUrl ?? ''),
                  Gap(20.h),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final item = panchang.festivals?[index];
                      return Container(
                        padding: EdgeInsets.all(10.sp),
                        decoration: BoxDecoration(
                          color: AppColor.mahroonColor,
                          borderRadius: BorderRadius.circular(15.r),
                        ),
                        child: Row(
                          children: [
                            Text(
                              Helper().formatFestivalDateShort(
                                item?.date ?? '',
                              ),
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColor.white,
                                  ),
                            ),
                            Gap(10.w),
                            Container(
                              width: 2.w,
                              height: 40.h,
                              color: AppColor.white,
                            ),
                            Gap(10.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item?.name?[Get.locale?.languageCode] ?? '',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: AppColor.white,
                                        ),
                                  ),
                                  Text(
                                    item?.name?['en'] ?? '',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: AppColor.white,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => Gap(10.h),
                    itemCount: panchang.festivals?.length ?? 0,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
