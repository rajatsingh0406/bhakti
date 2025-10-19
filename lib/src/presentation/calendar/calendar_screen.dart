// ignore_for_file: deprecated_member_use

import 'package:bhakti_bhav/src/application/auth/auth_controller.dart';
import 'package:bhakti_bhav/src/application/home/home_controller.dart';
import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/data/model/calendar/panchang_calendar_model.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/helper/helper.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/card_blur_widget.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_app_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController homeController = Get.find<HomeController>();
    final AuthController authController = Get.find<AuthController>();
    debugPrint('Is user logged in: ${authController.isUserLoggedIn}');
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
            child: SingleChildScrollView(
              child: Column(
                children: [
                  CommonAppHeader(title: 'हिन्दी कैलेंडर (Hindi Calendar)'),
                  // Center(child: Text('Calendar Screen')),
                  Gap(20.h),
                  FutureBuilder<PanchangCalendarModel?>(
                    future: homeController.fetchPanchangCalendarData(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      } else if (!snapshot.hasData) {
                        return Center(
                          child: Text('No Panchang data available'),
                        );
                      } else {
                        final dataWrapper = snapshot.data?.data;
                        final List<CalendarData> months =
                            dataWrapper?.data ?? [];
                        debugPrint('calendar months count: ${months.length}');

                        // pick list index for current month (fallback to first)
                        final now = DateTime.now();
                        int currentIndex = months.indexWhere(
                          (m) => m.monthNumber == now.month,
                        );
                        if (currentIndex == -1 && months.isNotEmpty) {
                          currentIndex = 0;
                        }

                        final currentMonth = (months.isNotEmpty)
                            ? months[currentIndex]
                            : null;
                        final festivals = currentMonth?.festivals ?? [];

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GridView.builder(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisExtent: 40.h,
                                    crossAxisSpacing: 20.sp,
                                    mainAxisSpacing: 30.sp,
                                  ),
                              itemCount: months.length,
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                final panchang = months[index];
                                // final isSelected = index == currentIndex;
                                debugPrint(
                                  'Month: ${panchang.month?.hi} -- ${panchang.monthNumber} ---- ${panchang.accessType}',
                                );
                                return InkWell(
                                  onTap: panchang.accessType == 'free'
                                      ? () {
                                          // tapping a month sets it as current and navigates to detail

                                          Get.toNamed(
                                            Routes.calendarDetail,
                                            arguments: {'panchang': panchang},
                                          );
                                        }
                                      : () {
                                          Get.toNamed(
                                            Routes.subscriptionScreen,
                                          );
                                          return;
                                        },
                                  child: Stack(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          color: AppColor.white,
                                          borderRadius: BorderRadius.circular(
                                            30.r,
                                          ),
                                          border: Border.all(
                                            color: AppColor.mahroonColor,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: AppColor.black.withOpacity(
                                                0.12,
                                              ),
                                              blurRadius: 4.r,
                                              offset: Offset(0, 2.h),
                                            ),
                                          ],
                                          // border: Border.all(
                                          //   color: isSelected
                                          //       ? AppColor.mahroonColor
                                          //       : Colors.transparent,
                                          // ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            "${panchang.month?.hi ?? ''} (${panchang.month?.en ?? ''})",
                                            style: TextStyle(
                                              fontSize: 14.sp,
                                              color: AppColor.textColor,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ),
                                      if (panchang.accessType != 'free')
                                        const CardBlurWidget(),
                                    ],
                                  ),
                                );
                              },
                            ),

                            Gap(20.h),
                            festivals.isEmpty
                                ? Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 4.sp,
                                    ),
                                    child: Text(
                                      'इस महीने कोई त्यौहार नहीं मिला।',
                                      style: TextStyle(
                                        color: AppColor.textColor,
                                        fontSize: 14.sp,
                                      ),
                                    ),
                                  )
                                : Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${currentMonth?.month?.hi ?? ''} (${currentMonth?.year ?? ''})',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                      Gap(10.h),
                                      ListView.separated(
                                        shrinkWrap: true,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        itemCount: festivals.length,
                                        separatorBuilder: (_, __) => Gap(10.h),
                                        itemBuilder: (context, index) {
                                          final item = festivals[index];
                                          debugPrint(
                                            'Festival item: ${item.name?.hi} -- ${item.kathaId} ---- ${item.accessType}',
                                          );
                                          final displayData = Helper()
                                              .getDateAndDay(item.date);

                                          return Stack(
                                            children: [
                                              InkWell(
                                                onTap: item.accessType != 'paid'
                                                    ? () {
                                                        debugPrint(
                                                          'this is the calendar item tap',
                                                        );
                                                        debugPrint(
                                                          'this is the calendar item id ${item.kathaId}',
                                                        );
                                                        if (item.kathaId ==
                                                            null) {
                                                          Fluttertoast.showToast(
                                                            msg:
                                                                'No Katha available',
                                                          );
                                                          return;
                                                        }
                                                        Get.toNamed(
                                                          Routes.vratDetail,
                                                          arguments: {
                                                            'page':
                                                                item.kathaId ??
                                                                '',
                                                          },
                                                        );
                                                      }
                                                    : () {
                                                        Get.toNamed(
                                                          Routes
                                                              .subscriptionScreen,
                                                        );
                                                      },
                                                child: Container(
                                                  padding: EdgeInsets.all(
                                                    10.sp,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color:
                                                        AppColor.mahroonColor,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          15.r,
                                                        ),
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      Expanded(
                                                        child: Row(
                                                          children: [
                                                            Text(
                                                              displayData['day'] ??
                                                                  '',
                                                              style: Theme.of(context)
                                                                  .textTheme
                                                                  .bodyMedium
                                                                  ?.copyWith(
                                                                    fontSize:
                                                                        14.sp,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    color: AppColor
                                                                        .white,
                                                                  ),
                                                            ),
                                                            Gap(5.w),
                                                            Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                // "10"
                                                                Text(
                                                                  displayData['hindiDayName'] ??
                                                                      '',
                                                                  style: Theme.of(context)
                                                                      .textTheme
                                                                      .bodyMedium
                                                                      ?.copyWith(
                                                                        fontSize:
                                                                            14.sp,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        color: AppColor
                                                                            .white,
                                                                      ),
                                                                ), // "Oct 2025"
                                                                Text(
                                                                  displayData['englishDayName'] ??
                                                                      '',
                                                                  style: Theme.of(context)
                                                                      .textTheme
                                                                      .bodyMedium
                                                                      ?.copyWith(
                                                                        fontSize:
                                                                            14.sp,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        color: AppColor
                                                                            .white,
                                                                      ),
                                                                ), // "(Wed)"
                                                              ],
                                                            ),
                                                          ],
                                                        ),
                                                      ),

                                                      // Gap(10.w),
                                                      Container(
                                                        width: 2.w,
                                                        height: 40.h,
                                                        color: AppColor.white,
                                                      ),
                                                      Gap(10.w),
                                                      Expanded(
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              item.name?.hi ??
                                                                  '',
                                                              style: Theme.of(context)
                                                                  .textTheme
                                                                  .bodyMedium
                                                                  ?.copyWith(
                                                                    fontSize:
                                                                        14.sp,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    color: AppColor
                                                                        .white,
                                                                  ),
                                                            ),
                                                            Text(
                                                              item.name?.en ??
                                                                  '',
                                                              style: Theme.of(context)
                                                                  .textTheme
                                                                  .bodyMedium
                                                                  ?.copyWith(
                                                                    fontSize:
                                                                        12.sp,
                                                                    color: AppColor
                                                                        .white
                                                                        .withOpacity(
                                                                          0.9,
                                                                        ),
                                                                  ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Icon(
                                                        Icons.arrow_forward_ios,
                                                        size: 16.sp,
                                                        color: AppColor.white,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),

                                              if (item.accessType != 'free')
                                                const CardBlurWidget(),
                                            ],
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                          ],
                        );
                      }
                    },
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
