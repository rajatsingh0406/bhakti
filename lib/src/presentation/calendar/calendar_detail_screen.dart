import 'package:bhakti_bhav/src/application/home/home_controller.dart';
import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/data/model/calendar/panchang_calendar_model.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/helper/helper.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/card_blur_widget.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_box_appbar.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_cache_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class CalendarDetailScreen extends StatefulWidget {
  const CalendarDetailScreen({super.key, required this.panchang});
  final CalendarData panchang;

  @override
  State<CalendarDetailScreen> createState() => _CalendarDetailScreenState();
}

class _CalendarDetailScreenState extends State<CalendarDetailScreen> {
  final HomeController homeController = Get.find<HomeController>();
  late CalendarData currentPanchang;
  List<CalendarData> allMonths = [];
  int currentIndex = 0;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    currentPanchang = widget.panchang;
    _loadAllMonths();
  }

  Future<void> _loadAllMonths() async {
    try {
      final panchangModel = await homeController.fetchPanchangCalendarData();
      if (panchangModel.data != null) {
        allMonths = panchangModel.data?.data ?? [];
        // Find current month index
        currentIndex = allMonths.indexWhere(
          (month) => month.id == widget.panchang.id,
        );
        if (currentIndex == -1) currentIndex = 0;
      }
    } catch (e) {
      debugPrint('Error loading months: $e');
    }
  }

  void _navigateToMonth(bool isNext) {
    if (allMonths.isEmpty) return;

    setState(() {
      isLoading = true;
    });

    if (isNext) {
      // Forward arrow - next month
      if (currentIndex < allMonths.length - 1) {
        currentIndex++;
      } else {
        // Loop to first month
        currentIndex = 0;
      }
    } else {
      // Back arrow - previous month
      if (currentIndex > 0) {
        currentIndex--;
      } else {
        // Loop to last month
        currentIndex = allMonths.length - 1;
      }
    }

    currentPanchang = allMonths[currentIndex];

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('calendar image url --- ${currentPanchang.calendarImageUrl}');
    debugPrint('calendar festivals ---  ${currentPanchang.month?.hi}');

    if (isLoading) {
      return Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/newAssets/repeat_bg.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: const Center(child: CircularProgressIndicator()),
        ),
      );
    }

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
                  CustomBoxAppHeader(
                    titleHindi: currentPanchang.month?.hi ?? '',
                    titleEnglish: currentPanchang.month?.en ?? '',
                    subtitle: 'हिन्दी कैलेंडर (Hindi Calendar)',
                  ),
                  Gap(30.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 35.sp),
                    child: Row(
                      children: [
                        InkWell(
                          onTap: () {
                            debugPrint('this is the back tap');
                            _navigateToMonth(false); // Previous month
                          },
                          child: Icon(
                            Icons.arrow_back_ios,
                            size: 18.sp,
                            color: AppColor.mahroonColor,
                          ),
                        ),
                        Spacer(),
                        InkWell(
                          onTap: () {
                            debugPrint('this is the month tap');
                          },
                          child: Text(
                            '${currentPanchang.month?.hi} (${currentPanchang.month?.en})',
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  color: AppColor.black,
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ),
                        Spacer(),
                        InkWell(
                          onTap: () {
                            debugPrint('this is the forward tap');
                            _navigateToMonth(true); // Next month
                          },
                          child: Icon(
                            Icons.arrow_forward_ios,
                            size: 18.sp,
                            color: AppColor.mahroonColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Gap(20.h),
                  AspectRatio(
                    aspectRatio: 2 / 3,
                    child: CustomCacheImage(
                      imageUrl: currentPanchang.imageUrl ?? '',
                    ),
                  ),
                  Gap(20.h),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final item = currentPanchang.festivals?[index];
                      final displayData = Helper().getDateAndDay(item?.date);
                      return Stack(
                        children: [
                          Container(
                            padding: EdgeInsets.all(10.sp),
                            decoration: BoxDecoration(
                              color: AppColor.mahroonColor,
                              borderRadius: BorderRadius.circular(15.r),
                            ),
                            child: InkWell(
                              // onTap: () {
                              //   if(item?.accessType != 'free'){
                              //     Fluttertoast.showToast(msg: 'Please subscribe to access this content');
                              //     debugPrint('this is the paid calendar item tap');
                              //     Get.toNamed(Routes.subscriptionScreen);
                              //     return;
                              //   }
                              //   debugPrint('this is the calendar item tap');
                              //   debugPrint(
                              //     'this is the calendar item id ${item?.kathaId}',
                              //   );
                              //   if (item?.kathaId == null) {
                              //     Fluttertoast.showToast(msg: 'No Katha available');
                              //     return;
                              //   }
                              //   Get.toNamed(
                              //     Routes.vratDetail,
                              //     arguments: {'page': item?.kathaId},
                              //   );
                              // },
                              onTap: item?.accessType != 'paid'
                                  ? () {
                                      debugPrint(
                                        'this is the calendar item tap',
                                      );
                                      debugPrint(
                                        'this is the calendar item id ${item?.kathaId}',
                                      );
                                      // if (item?.kathaId == null) {
                                      //   Fluttertoast.showToast(
                                      //     msg: 'No Katha availabRle',
                                      //   );
                                      //   return;
                                      // }
                                      if (item?.kathaId == null ||
                                          item!.kathaId!.isEmpty) {
                                        Fluttertoast.showToast(
                                          msg: 'No Katha available',
                                        );
                                        return;
                                      }

                                      Get.toNamed(
                                        Routes.vratDetail,
                                        arguments: {
                                          'page': item?.kathaId ?? '',
                                        },
                                      );
                                    }
                                  : () {
                                      Get.toNamed(Routes.subscriptionScreen);
                                    },
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Text(
                                          displayData['day'] ?? '',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium
                                              ?.copyWith(
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w500,
                                                color: AppColor.white,
                                              ),
                                        ),
                                        Gap(5.w),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            // "10"
                                            Text(
                                              displayData['hindiDayName'] ?? '',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium
                                                  ?.copyWith(
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w500,
                                                    color: AppColor.white,
                                                  ),
                                            ), // "Oct 2025"
                                            Text(
                                              displayData['englishDayName'] ??
                                                  '',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium
                                                  ?.copyWith(
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w500,
                                                    color: AppColor.white,
                                                  ),
                                            ), // "(Wed)"
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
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
                          ),
                          if (item?.accessType != 'free') CardBlurWidget(),
                        ],
                      );
                    },
                    separatorBuilder: (context, index) => Gap(10.h),
                    itemCount: currentPanchang.festivals?.length ?? 0,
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
