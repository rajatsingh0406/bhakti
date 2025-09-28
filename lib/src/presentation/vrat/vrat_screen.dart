// ignore_for_file: deprecated_member_use

import 'package:bhakti_bhav/src/application/home/home_controller.dart';
import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/data/model/home/vrat_model.dart';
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
                  child: StreamBuilder<List<VratModel>>(
                    stream: homeController.fetchVratData(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        return Center(child: Text('No Vrat data available'));
                      } else {
                        final vratList = snapshot.data!;
                        return Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.sp,
                            vertical: 30.sp,
                          ),
                          child: GridView.builder(
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  // childAspectRatio: 0.8,
                                  mainAxisExtent: 140.h,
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
                                    arguments: {'page': vrat},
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
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 50.sp,
                                        ),
                                        child: CustomCacheImage(
                                          imageUrl: vrat.imageUrl,
                                          height: 60.h,
                                          width: 75.w,
                                          borderRadius: BorderRadius.zero,
                                          // fit: BoxFit.cover,
                                        ),
                                      ),
                                      Gap(10.h),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 10.sp,
                                        ),
                                        child: Center(
                                          child: Text(
                                            vrat.title?[Get
                                                    .locale
                                                    ?.languageCode] ??
                                                '',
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
                                            vrat.title?['en'] ?? '',
                                            // textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: 12.sp,
                                              // fontWeight: FontWeight.bold,
                                              color: AppColor.textColor,
                                            ),
                                          ),
                                        ),
                                      ),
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
