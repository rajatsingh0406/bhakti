// ignore_for_file: deprecated_member_use

import 'package:bhakti_bhav/src/application/home/home_controller.dart';
import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/data/model/katha/katha_model.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_app_header.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_cache_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class VratScreen extends StatelessWidget {
  const VratScreen({super.key});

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
                CommonAppHeader(title: 'व्रत कथा (Vrat Katha)'),
                Expanded(
                  child: FutureBuilder<KathaModel?>(
                    future: homeController.fetchKathaData(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      } else if (!snapshot.hasData) {
                        return Center(child: Text('No Vrat data available'));
                      } else {
                        final vratList = snapshot.data?.data ?? [];
                        return Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.sp,
                            vertical: 30.sp,
                          ),
                          child: GridView.builder(
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  mainAxisExtent: 190.h,
                                  crossAxisSpacing: 20.sp,
                                  mainAxisSpacing: 20.sp,
                                ),
                            itemCount: vratList.length,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              final vrat = vratList[index];
                              return InkWell(
                                onTap: () {
                                  Get.toNamed(
                                    Routes.vratDetail,
                                    arguments: {'page': vrat.id},
                                  );
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppColor.white,
                                    borderRadius: BorderRadius.circular(20.r),
                                    border: Border.all(
                                      color: AppColor.mahroonColor,
                                      // width: 1.5.w,
                                    ),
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
                                        CrossAxisAlignment.start,
                                    children: [
                                      Gap(15.h),
                                      vrat.imageUrl != null &&
                                              vrat.imageUrl!.isNotEmpty
                                          ? Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 10.sp,
                                              ),
                                              child: AspectRatio(
                                                aspectRatio: 1.sp,
                                                child: CustomCacheImage(
                                                  borderRadius:
                                                      BorderRadius.zero,
                                                  imageUrl:
                                                      vrat.imagethumb ?? '',
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                            )
                                          : const Center(
                                              child: Text('No image available'),
                                            ),
                                      // Padding(
                                      //   padding: EdgeInsets.symmetric(
                                      //     horizontal: 50.sp,
                                      //   ),
                                      //   child: CustomCacheImage(
                                      //     imageUrl: vrat.imagethumb,
                                      //     height: 60.h,
                                      //     width: 75.w,
                                      //     borderRadius: BorderRadius.zero,
                                      //     color: AppColor.transparentColor,
                                      //     fit: BoxFit.cover,
                                      //   ),
                                      // ),
                                      // vrat.imageUrl != null &&
                                      //         vrat.imageUrl!.isNotEmpty
                                      //     ? FutureBuilder<Size>(
                                      //         future: ImageResize()
                                      //             .getImageSize(vrat.imageUrl!),
                                      //         builder: (context, snapshot) {
                                      //           if (snapshot.connectionState ==
                                      //               ConnectionState.waiting) {
                                      //             return const Center(
                                      //               child:
                                      //                   CircularProgressIndicator(
                                      //                     color: AppColor
                                      //                         .mahroonColor,
                                      //                   ),
                                      //             );
                                      //           }
                                      //           if (snapshot.connectionState ==
                                      //                   ConnectionState.done &&
                                      //               snapshot.hasData) {
                                      //             final size = snapshot.data!;
                                      //             final aspectRatio =
                                      //                 size.width / size.height;
                                      //             // final aspectRatio = 740 / 740;
                                      //             return Padding(
                                      //               padding:
                                      //                   EdgeInsets.symmetric(
                                      //                     horizontal: 10.sp,
                                      //                   ),
                                      //               child: AspectRatio(
                                      //                 aspectRatio: aspectRatio,
                                      //                 child: CustomCacheImage(
                                      //                   imageUrl:
                                      //                       vrat.imagethumb ??
                                      //                       '',
                                      //                 ),
                                      //               ),
                                      //             );
                                      //           } else {
                                      //             return const Center(
                                      //               child:
                                      //                   CircularProgressIndicator(),
                                      //             );
                                      //           }
                                      //         },
                                      //       )
                                      //     : const Center(
                                      //         child: Text('No image available'),
                                      //       ),
                                      Gap(10.h),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 10.sp,
                                        ),
                                        child: Center(
                                          child: Text(
                                            vrat.name?.hi ?? '',
                                            // textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: 14.sp,
                                              // fontWeight: FontWeight.bold,
                                              color: AppColor.textColor,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 10.sp,
                                        ),
                                        child: Center(
                                          child: Text(
                                            vrat.name?.en ?? '',
                                            // textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: 12.sp,
                                              // fontWeight: FontWeight.bold,
                                              color: AppColor.textColor,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Gap(10.h),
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
