// ignore_for_file: deprecated_member_use

import 'package:bhakti_bhav/src/application/home/home_controller.dart';
import 'package:bhakti_bhav/src/data/model/home/rasifal_model.dart';
import 'package:bhakti_bhav/src/data/model/home/single_rasifal_model.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_app_header.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_cache_image.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class RasifalScreen extends StatelessWidget {
  const RasifalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController homeController = Get.find<HomeController>();
    return Scaffold(
      // appBar: AppBar(title: Text(AppLocalizations.of(context)!.vrat)),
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
                CommonAppHeader(title: 'आज का राशिफल (Aaj Ka Rashifal)'),
                Expanded(
                  child: FutureBuilder<RashifalModel?>(
                    future: homeController.fetchRashifalData(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      } else if (!snapshot.hasData) {
                        return Center(
                          child: Text('No Rashifal data available'),
                        );
                      } else {
                        // final rashifal = snapshot.data!;
                        // final List<Point> rashifalItems = snapshot.data?.data
                        //     ?.expand(
                        //       (model) => (model.points ?? [])
                        //           .cast<Point>(),
                        //     )
                        //     .toList();
                        final rashifalItems = snapshot.data?.data ?? [];
                        debugPrint('Rashifal Items: ${rashifalItems.length}');
                        return Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.sp,
                            vertical: 30.sp,
                          ),
                          child: GridView.builder(
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3,
                                  // childAspectRatio: 0.8,
                                  mainAxisExtent: 115.h,
                                  crossAxisSpacing: 20.sp,
                                  mainAxisSpacing: 20.sp,
                                ),
                            itemCount: rashifalItems.length,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              final rashifalItem = rashifalItems[index];
                              debugPrint('Rashifal Item: ${rashifalItem.id}');
                              return InkWell(
                                onTap: () {
                                  debugPrint(
                                    'this is the rashifal item tap $rashifalItem',
                                  );
                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return Dialog(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            16.r,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.all(16.sp),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              CachedNetworkImage(
                                                imageUrl:
                                                    rashifalItem.imageUrl ?? '',
                                                color: AppColor.mahroonColor,
                                                height: 60.h,
                                                width: 60.h,
                                              ),
                                              Gap(10.h),
                                              Text(
                                                '${rashifalItem.name?.hi ?? ''} (${rashifalItem.name?.en ?? ''})',
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 18.sp,
                                                  color: AppColor.mahroonColor,
                                                ),
                                                textAlign: TextAlign.center,
                                              ),
                                              Gap(10.h),
                                              FutureBuilder<
                                                SingleRasifalModel?
                                              >(
                                                future: homeController
                                                    .fetchSingleRasifalData(
                                                      rashifalItem.id ?? '',
                                                    ),
                                                builder: (context, snapshot) {
                                                  if (snapshot
                                                          .connectionState ==
                                                      ConnectionState.waiting) {
                                                    return const Center(
                                                      child:
                                                          CircularProgressIndicator(),
                                                    );
                                                  } else if (snapshot
                                                      .hasError) {
                                                    return Center(
                                                      child: Text(
                                                        'Error: ${snapshot.error}',
                                                      ),
                                                    );
                                                  } else if (!snapshot
                                                      .hasData) {
                                                    return Column(
                                                      children: [
                                                        Text(
                                                          'Rasifal not available for today ',
                                                          style: Theme.of(context)
                                                              .textTheme
                                                              .bodyMedium
                                                              ?.copyWith(
                                                                fontSize: 14.sp,
                                                                color: AppColor
                                                                    .textColor,
                                                              ),
                                                        ),
                                                        Text(
                                                          'आज के लिए राशिफल उपलब्ध नहीं है।',
                                                          style: Theme.of(context)
                                                              .textTheme
                                                              .bodyMedium
                                                              ?.copyWith(
                                                                fontSize: 14.sp,
                                                                color: AppColor
                                                                    .textColor,
                                                              ),
                                                        ),
                                                      ],
                                                    );
                                                  } else {
                                                    final rasifalDetails =
                                                        snapshot.data;
                                                    final List<String>
                                                    hiPoints =
                                                        (rasifalDetails!
                                                                .points
                                                                ?.isNotEmpty ??
                                                            false)
                                                        ? List<String>.from(
                                                            (rasifalDetails
                                                                    .points!
                                                                    .first
                                                                    .hi ??
                                                                const <
                                                                  String
                                                                >[]),
                                                          )
                                                        : const <String>[];

                                                    final List<String>
                                                    enPoints =
                                                        (rasifalDetails
                                                                .points
                                                                ?.isNotEmpty ??
                                                            false)
                                                        ? List<String>.from(
                                                            (rasifalDetails
                                                                    .points!
                                                                    .first
                                                                    .en ??
                                                                const <
                                                                  String
                                                                >[]),
                                                          )
                                                        : const <String>[];
                                                    return Column(
                                                      children: [
                                                        // Hindi bullets
                                                        if (rasifalDetails
                                                            .points!
                                                            .isNotEmpty) ...[
                                                          ...hiPoints.map(
                                                            (line) => Row(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Text(
                                                                  '• ',
                                                                  style: TextStyle(
                                                                    fontSize:
                                                                        18.sp,
                                                                    color: AppColor
                                                                        .mahroonColor,
                                                                  ),
                                                                ),
                                                                Expanded(
                                                                  child: Text(
                                                                    line,
                                                                    style: Theme.of(context)
                                                                        .textTheme
                                                                        .bodyMedium
                                                                        ?.copyWith(
                                                                          fontSize:
                                                                              14.sp,
                                                                          color:
                                                                              AppColor.textColor,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                        Gap(10.h),
                                                        ...enPoints.map(
                                                          (line) => Row(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Text(
                                                                '• ',
                                                                style: TextStyle(
                                                                  fontSize:
                                                                      18.sp,
                                                                  color: AppColor
                                                                      .mahroonColor,
                                                                ),
                                                              ),
                                                              Expanded(
                                                                child: Text(
                                                                  line,
                                                                  style: Theme.of(context)
                                                                      .textTheme
                                                                      .bodyMedium
                                                                      ?.copyWith(
                                                                        fontSize:
                                                                            14.sp,
                                                                        color: AppColor
                                                                            .textColor,
                                                                      ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    );
                                                  }
                                                },
                                              ),

                                              Gap(20.h),
                                              ElevatedButton(
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor:
                                                      AppColor.mahroonColor,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          24.r,
                                                        ),
                                                  ),
                                                ),
                                                onPressed: () =>
                                                    Navigator.of(context).pop(),
                                                child: Text(
                                                  'Close',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppColor.mahroonColor,
                                    borderRadius: BorderRadius.circular(20.r),
                                    boxShadow: [
                                      BoxShadow(
                                        color: AppColor.black.withOpacity(0.25),
                                        blurRadius: 4.r,
                                        offset: Offset(0, 2.h),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Gap(10.h),
                                      CustomCacheImage(
                                        imageUrl: rashifalItem.imageUrl ?? '',
                                        width: 50.h,
                                        height: 50.h,
                                        color: AppColor.transparentColor,
                                        borderRadius: BorderRadius.zero,
                                        fit: BoxFit.cover,
                                      ),
                                      Gap(5.h),

                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 10.sp,
                                        ),
                                        child: Center(
                                          child: Text(
                                            rashifalItem.name?.en ?? '',
                                            style: Theme.of(  context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                  fontSize: 13.sp,
                                                  color: AppColor.white,
                                                ),
                                          ),
                                        ),
                                      ),
                                      Gap(5.h),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 10.sp,
                                        ),
                                        child: Center(
                                          child: Text(
                                            rashifalItem.name?.hi ?? '',
                                            // textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: 13.sp,
                                              // fontWeight: FontWeight.bold,
                                              color: AppColor.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Gap(5.h),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
