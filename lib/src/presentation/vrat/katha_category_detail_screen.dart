// ignore_for_file: deprecated_member_use

import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/data/model/katha/katha_category_model.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_app_header.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_image_text_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class KathaCategoryDetailScreen extends StatelessWidget {
  const KathaCategoryDetailScreen({super.key, required this.kathaModel});
  final List<Katha> kathaModel;

  @override
  Widget build(BuildContext context) {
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
                CommonAppHeader(title: 'कथा (Katha)'),
                // Add your widgets here
                Gap(30.h),

                ListView.separated(
                  // gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  //   crossAxisCount: 2,
                  //   mainAxisExtent: 210.h,
                  //   crossAxisSpacing: 20.sp,
                  //   mainAxisSpacing: 20.sp,
                  // ),
                  itemCount: kathaModel.length,
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    final vrat = kathaModel[index];
                    return CommonImageTextBox(
                      onTap: () {
                        Get.toNamed(
                          Routes.vratDetail,
                          arguments: {'page': vrat.id},
                        );
                      },
                      imageUrl: vrat.imagethumb ?? '',
                      hindiTitle: vrat.name?.hi ?? '',
                      englishTitle: vrat.name?.en ?? '',
                    );
                    // InkWell(
                    //   onTap: () {
                    //     Get.toNamed(
                    //       Routes.vratDetail,
                    //       arguments: {'page': vrat.id},
                    //     );
                    //   },
                    //   child: Container(
                    //     decoration: BoxDecoration(
                    //       color: AppColor.white,
                    //       borderRadius: BorderRadius.circular(20.r),
                    //       border: Border.all(
                    //         color: AppColor.mahroonColor,
                    //         // width: 1.5.w,
                    //       ),
                    //       boxShadow: [
                    //         BoxShadow(
                    //           color: AppColor.black.withOpacity(0.25),
                    //           blurRadius: 4.r,
                    //           offset: Offset(0, 2.h),
                    //         ),
                    //       ],
                    //     ),
                    //     child: Column(
                    //       crossAxisAlignment: CrossAxisAlignment.start,
                    //       children: [
                    //         Gap(15.h),
                    //         vrat.imageUrl != null &&
                    //                 vrat.imageUrl?.isNotEmpty == true
                    //             ? Padding(
                    //                 padding: EdgeInsets.symmetric(
                    //                   horizontal: 10.sp,
                    //                 ),
                    //                 child: AspectRatio(
                    //                   aspectRatio: 1.sp,
                    //                   child: CustomCacheImage(
                    //                     color: AppColor.transparentColor,
                    //                     borderRadius: BorderRadius.zero,
                    //                     imageUrl: vrat.imagethumb ?? '',
                    //                     fit: BoxFit.cover,
                    //                   ),
                    //                 ),
                    //               )
                    //             : const Center(
                    //                 child: Text('No image available'),
                    //               ),
                    //         //       ),
                    //         Gap(10.h),
                    //         Padding(
                    //           padding: EdgeInsets.symmetric(horizontal: 10.sp),
                    //           child: Center(
                    //             child: Text(
                    //               vrat.name?.hi ?? '',
                    //               // textAlign: TextAlign.center,
                    //               style: TextStyle(
                    //                 fontSize: 14.sp,
                    //                 // fontWeight: FontWeight.bold,
                    //                 color: AppColor.textColor,
                    //               ),
                    //             ),
                    //           ),
                    //         ),
                    //         Padding(
                    //           padding: EdgeInsets.symmetric(horizontal: 10.sp),
                    //           child: Center(
                    //             child: Text(
                    //               vrat.name?.en ?? '',
                    //               // textAlign: TextAlign.center,
                    //               style: TextStyle(
                    //                 fontSize: 12.sp,
                    //                 // fontWeight: FontWeight.bold,
                    //                 color: AppColor.textColor,
                    //               ),
                    //             ),
                    //           ),
                    //         ),
                    //         // Gap(10.h),
                    //       ],
                    //     ),
                    //   ),
                    // );
                  },
                  separatorBuilder: (context, index) => Gap(10.h),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
