// ignore_for_file: deprecated_member_use

import 'package:bhakti_bhav/src/application/home/home_controller.dart';
import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/data/model/home/panchang_calendar_model.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/helper/helper.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_app_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController homeController = Get.find<HomeController>();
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
            padding: EdgeInsets.symmetric(horizontal: 16.sp, vertical: 10.sp),
            child: Column(
              children: [
                CommonAppHeader(title: 'हिन्दी कैलेंडर (Hindi Calendar)'),
                // Center(child: Text('Calendar Screen')),
                Gap(20.h),
                Expanded(
                  child: StreamBuilder<List<PanchangCalendarModel>>(
                    stream: homeController.fetchPanchangCalendar(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        return Center(
                          child: Text('No Panchang Calendar data available'),
                        );
                      } else {
                        final panchangList = snapshot.data!;
                        // pick current month panchang (fallback to index if names don't match)
                        final now = DateTime.now();
                        const monthNames = [
                          'January',
                          'February',
                          'March',
                          'April',
                          'May',
                          'June',
                          'July',
                          'August',
                          'September',
                          'October',
                          'November',
                          'December',
                        ];
                        final currentMonthName = monthNames[now.month - 1];
                        final PanchangCalendarModel currentPanchang =
                            panchangList.firstWhere(
                              (p) =>
                                  (p.month?['en'] ?? '')
                                      .toString()
                                      .toLowerCase() ==
                                  currentMonthName.toLowerCase(),
                              orElse: () {
                                // fallback assuming list is in month order
                                if (panchangList.length >= now.month) {
                                  return panchangList[now.month - 1];
                                }
                                return panchangList.first;
                              },
                            );
                        final festivals = currentPanchang.festivals ?? [];
                        return Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.sp,
                            vertical: 30.sp,
                          ),
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                GridView.builder(
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2,
                                        // childAspectRatio: 0.8,
                                        mainAxisExtent: 40.h,
                                        crossAxisSpacing: 20.sp,
                                        mainAxisSpacing: 30.sp,
                                      ),
                                  itemCount: panchangList.length,
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemBuilder: (context, index) {
                                    final panchang = panchangList[index];
                                    return InkWell(
                                      onTap: () {
                                        Get.toNamed(
                                          Routes.calendarDetail,
                                          arguments: {'panchang': panchang},
                                        );
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: AppColor.white,
                                          borderRadius: BorderRadius.circular(
                                            30.r,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: AppColor.black.withOpacity(
                                                0.25,
                                              ),
                                              blurRadius: 4.r,
                                              offset: Offset(0, 2.h),
                                            ),
                                          ],
                                        ),
                                        // padding: EdgeInsets.all(10.sp),
                                        child: Center(
                                          child: Text(
                                            "${panchang.month?[Get.locale?.languageCode] ?? ''} (${panchang.month?['en'] ?? ''})",
                                            // textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: 14.sp,
                                              // fontWeight: FontWeight.bold,
                                              color: AppColor.textColor,
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                                Gap(20.h),
                                ListView.separated(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    final item = festivals[index];
                                    return Container(
                                      padding: EdgeInsets.all(10.sp),
                                      decoration: BoxDecoration(
                                        color: AppColor.mahroonColor,
                                        borderRadius: BorderRadius.circular(
                                          15.r,
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          Text(
                                            Helper().formatFestivalDateShort(
                                              item?.date ?? '',
                                            ),
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium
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
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  item?.name?[Get
                                                          .locale
                                                          ?.languageCode] ??
                                                      '',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium
                                                      ?.copyWith(
                                                        fontSize: 14.sp,
                                                        fontWeight:
                                                            FontWeight.w500,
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
                                                        fontWeight:
                                                            FontWeight.w500,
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
                                  separatorBuilder: (context, index) =>
                                      Gap(10.h),
                                  itemCount: festivals.length,
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                    },
                  ),
                ),

                // Gap(50.h),
                // Image.asset('assets/calendar/jan2025.png'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
