// ignore_for_file: deprecated_member_use

import 'package:bhakti_bhav/src/application/arti/arti_controller.dart';
import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/data/model/arti/arti_model.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_app_header.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_cache_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ArtiScreen extends StatelessWidget {
  const ArtiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ArtiController artiController = Get.find<ArtiController>();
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
                CommonAppHeader(title: 'आरती (Arti)'),
                Gap(20.h),
                Expanded(
                  child: FutureBuilder<ArtiModel?>(
                    future: artiController.fetchArtiData(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      } else if (!snapshot.hasData) {
                        return Center(child: Text('No Chalisa data available'));
                      } else {
                        final artiList = snapshot.data?.data ?? [];
                        return ListView.separated(
                          itemCount: artiList.length,
                          itemBuilder: (context, index) {
                            final arti = artiList[index];
                            return InkWell(
                              onTap: () {
                                Get.toNamed(
                                  Routes.singleArti,
                                  arguments: {'page': arti.id},
                                );
                              },
                              child: Stack(
                                children: [
                                  CustomCacheImage(
                                    imageUrl: arti.imageUrl ?? '',
                                    height: 150.h,
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                  Positioned(
                                    right: 0,
                                    left: 0,
                                    bottom: 0.h,
                                    child: Container(
                                      padding: EdgeInsets.all(12.sp),
                                      // margin: EdgeInsets.symmetric(
                                      //   horizontal: 5.sp,
                                      // ),
                                      decoration: BoxDecoration(
                                        color: Colors.black.withOpacity(0.85),
                                        borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(15.r),
                                          bottomRight: Radius.circular(15.r),
                                        ),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            arti.name?.hi ?? '',
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium
                                                ?.copyWith(
                                                  color: Colors.white,
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                          ),
                                          SizedBox(height: 5.h),
                                          Text(
                                            arti.name?.en ?? '',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                  color: Colors.white,
                                                  fontSize: 14.sp,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                          separatorBuilder: (context, index) => Gap(20.sp),
                        );
                        // Padding(
                        //   padding: EdgeInsets.symmetric(
                        //     horizontal: 20.sp,
                        //     vertical: 30.sp,
                        //   ),
                        //   child: GridView.builder(
                        //     gridDelegate:
                        //         SliverGridDelegateWithFixedCrossAxisCount(
                        //           crossAxisCount: 2,
                        //           // childAspectRatio: 0.8,
                        //           mainAxisExtent: 140.h,
                        //           crossAxisSpacing: 20.sp,
                        //           mainAxisSpacing: 20.sp,
                        //         ),
                        //     itemCount: chalisaList.length,
                        //     shrinkWrap: true,
                        //     itemBuilder: (context, index) {
                        //       final arti = chalisaList[index];

                        //       print(
                        //         'this is the image --- ${arti.imagethumb} ----- ${arti.name?.en ?? ''}',
                        //       );
                        //       return InkWell(
                        //         onTap: () {
                        //           Get.toNamed(
                        //             Routes.singleArti,
                        //             arguments: {'page': arti.id ?? ''},
                        //           );
                        //         },
                        //         child: Container(
                        //           decoration: BoxDecoration(
                        //             color: AppColor.white,
                        //             borderRadius: BorderRadius.circular(20.r),
                        //             border: Border.all(
                        //               color: AppColor.mahroonColor,
                        //               // width: 1.5.w,
                        //             ),
                        //             boxShadow: [
                        //               BoxShadow(
                        //                 color: AppColor.black.withOpacity(0.25),
                        //                 blurRadius: 4.r,
                        //                 offset: Offset(0, 2.h),
                        //               ),
                        //             ],
                        //           ),
                        //           child: Column(
                        //             crossAxisAlignment:
                        //                 CrossAxisAlignment.start,
                        //             children: [
                        //               Gap(15.h),
                        //               Padding(
                        //                 padding: EdgeInsets.symmetric(
                        //                   horizontal: 50.sp,
                        //                 ),
                        //                 child: CustomCacheImage(
                        //                   imageUrl: arti.imagethumb,
                        //                   height: 60.h,
                        //                   width: 75.w,
                        //                   borderRadius: BorderRadius.zero,
                        //                   color: AppColor.transparentColor,
                        //                   // fit: BoxFit.cover,
                        //                 ),
                        //               ),
                        //               Gap(10.h),
                        //               Padding(
                        //                 padding: EdgeInsets.symmetric(
                        //                   horizontal: 10.sp,
                        //                 ),
                        //                 child: Center(
                        //                   child: Text(
                        //                     arti.name?.hi ?? '',
                        //                     // textAlign: TextAlign.center,
                        //                     style: TextStyle(
                        //                       fontSize: 14.sp,
                        //                       // fontWeight: FontWeight.bold,
                        //                       color: AppColor.textColor,
                        //                     ),
                        //                   ),
                        //                 ),
                        //               ),
                        //               Padding(
                        //                 padding: EdgeInsets.symmetric(
                        //                   horizontal: 10.sp,
                        //                 ),
                        //                 child: Center(
                        //                   child: Text(
                        //                     arti.name?.en ?? '',
                        //                     // textAlign: TextAlign.center,
                        //                     style: TextStyle(
                        //                       fontSize: 12.sp,
                        //                       // fontWeight: FontWeight.bold,
                        //                       color: AppColor.textColor,
                        //                     ),
                        //                   ),
                        //                 ),
                        //               ),
                        //             ],
                        //           ),
                        //         ),
                        //       );
                        //     },
                        //   ),
                        // );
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
