import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/data/model/calendar/panchang_calendar_model.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/helper/helper.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_box_appbar.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_cache_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class CalendarDetailScreen extends StatelessWidget {
  const CalendarDetailScreen({super.key, required this.panchang});
  final CalendarData panchang;

  @override
  Widget build(BuildContext context) {
    debugPrint('calendar image url --- ${panchang.calendarImageUrl}');
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/newAssets/repeat_bg.png'),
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
                  CustomBoxAppHeader(
                    title: '${panchang.month?.hi} (${panchang.month?.en})',
                    subtitle: 'हिन्दी कैलेंडर (Hindi Calendar)',
                  ),
                  Gap(30.h),
                  Text(
                    '${panchang.month?.hi} (${panchang.month?.en})',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColor.black,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Gap(20.h),
                  AspectRatio(
                    aspectRatio: 2 / 3,
                    child: CustomCacheImage(imageUrl: panchang.imageUrl ?? ''),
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
                        child: InkWell(
                          onTap: () {
                            // if (item?.kathaId == null) return;
                            // Get.toNamed(
                            //   Routes.vratDetail,
                            //   arguments: {'vratId': item?.kathaId ?? ''},
                            // );
                            debugPrint('this is the calendar item tap');
                            debugPrint(
                              'this is the calendar item id ${item?.kathaId}',
                            );
                          },
                          child: Row(
                            children: [
                              Text(
                                Helper().formatFestivalDateTime(
                                  (item?.date ?? '') as DateTime?,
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
                                      item?.name?.hi ?? '',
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
                                      item?.name?.en ?? '',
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
                              Icon(
                                Icons.arrow_forward_ios,
                                size: 18.sp,
                                color: AppColor.white,
                              ),
                            ],
                          ),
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
