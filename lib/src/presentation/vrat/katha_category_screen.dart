// ignore_for_file: deprecated_member_use

import 'package:bhakti_bhav/src/application/home/home_controller.dart';
import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/data/model/katha/katha_category_model.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_app_header.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_cache_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class KathaCategoryScreen extends StatelessWidget {
  const KathaCategoryScreen({super.key});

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
                CommonAppHeader(title: 'कथा (Katha)'),
                Expanded(
                  child: FutureBuilder<KathaCategoryModel?>(
                    future: homeController.fetchKathaCategoryData(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      } else if (!snapshot.hasData) {
                        return Center(child: Text('No Vrat data available'));
                      } else {
                        // final vratList = snapshot.data ?? [];
                        final categories =
                            snapshot.data?.categories ?? <dynamic>[];
                        final uncategorized =
                            snapshot.data?.uncategorizedKathas ?? <dynamic>[];
                        final combined = [...categories, ...uncategorized];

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
                            itemCount: combined.length,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              final vrat = combined[index];
                              final isCategory = vrat is Category;
                              return InkWell(
                                onTap: () {
                                  if (isCategory) {
                                    final cat = vrat;
                                    if (cat.kathas != null &&
                                        cat.kathas!.isNotEmpty) {
                                      // Get.toNamed(
                                      //   Routes.vratDetail,
                                      //   arguments: {'page': cat.id},
                                      // );
                                      debugPrint(
                                        'Navigating to category with id: ${cat.kathas!.length}',
                                      );
                                      debugPrint(
                                        'Tapped on category ${cat.name?.en}',
                                      );
                                      Get.toNamed(
                                        Routes.kathaCategoryDetail,
                                        arguments: {'page': cat.kathas},
                                      );
                                    } else {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'No kathas available for ${cat.name?.en ?? 'this category'}',
                                          ),
                                        ),
                                      );
                                    }
                                  } else {
                                    final katha = vrat as Katha;
                                    Get.toNamed(
                                      Routes.vratDetail,
                                      arguments: {'page': katha.id},
                                    );

                                    debugPrint(
                                      'Tapped on katha ${katha.name?.en} ---- ${katha.id}',
                                    );
                                  }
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
                                      vrat?.imageUrl != null &&
                                              vrat?.imageUrl?.isNotEmpty == true
                                          ? Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 10.sp,
                                              ),
                                              child: AspectRatio(
                                                aspectRatio: 1.sp,
                                                child: CustomCacheImage(
                                                  color:
                                                      AppColor.transparentColor,
                                                  borderRadius:
                                                      BorderRadius.zero,
                                                  imageUrl:
                                                      vrat?.imagethumb ?? '',
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                            )
                                          : const Center(
                                              child: Text('No image available'),
                                            ),
                                      //       ),
                                      Gap(10.h),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 10.sp,
                                        ),
                                        child: Center(
                                          child: Text(
                                            vrat?.name?.hi ?? '',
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
                                            vrat?.name?.en ?? '',
                                            // textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: 12.sp,
                                              // fontWeight: FontWeight.bold,
                                              color: AppColor.textColor,
                                            ),
                                          ),
                                        ),
                                      ),
                                      // Gap(10.h),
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
