import 'package:bhakti_bhav/src/application/home/home_controller.dart';
import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/data/model/mantra/mantra_model.dart';
import 'package:bhakti_bhav/src/data/model/puja/puja_model.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/card_blur_widget.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_app_header.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_cache_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class PujaScreen extends StatelessWidget {
  const PujaScreen({super.key});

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
                CommonAppHeader(title: 'पूजा करे (Puja kare)'),
                // Add your widgets here
                Expanded(
                  child: FutureBuilder<List<PujaModel>?>(
                    future: homeController.fetchPujaData(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      } else if (!snapshot.hasData) {
                        return Center(child: Text('No Mantra data available'));
                      } else {
                        final pujaList = snapshot.data ?? [];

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
                                  mainAxisExtent: 190.h,
                                  crossAxisSpacing: 20.sp,
                                  mainAxisSpacing: 20.sp,
                                ),
                            itemCount: snapshot.data?.length ?? 0,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              final puja = pujaList[index];
                              debugPrint(
                                'Puja model length: ${puja.doc?.accessType} ---- ${puja.doc?.id}',
                              );
                              return InkWell(
                                onTap: puja.doc?.accessType == 'free'
                                    ? () {
                                        Get.toNamed(
                                          Routes.pujaDetail,
                                          // ✅ Remove the nested 'page' wrapper
                                          arguments: {
                                            'pujaId': puja.doc?.id ?? '',
                                            'pujaHindi': puja.name?.hi ?? '',
                                            'pujaEnglish': puja.name?.en ?? '',
                                          },
                                        );
                                      }
                                    : () {
                                        Get.toNamed(Routes.subscriptionScreen);
                                        return;
                                      },
                                child: Stack(
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        color: AppColor.white,
                                        borderRadius: BorderRadius.circular(
                                          20.r,
                                        ),
                                        border: Border.all(
                                          color: AppColor.mahroonColor,
                                          // width: 1.5.w,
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
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Gap(15.h),
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 10.sp,
                                            ),
                                            child: AspectRatio(
                                              aspectRatio: 1.sp,
                                              child: CustomCacheImage(
                                                borderRadius: BorderRadius.zero,
                                                imageUrl:
                                                    puja.doc?.imagethumb ?? '',
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                          Gap(10.h),
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 10.sp,
                                            ),
                                            child: Center(
                                              child: Text(
                                                puja.name?.hi ?? '',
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
                                                puja.name?.en ?? '',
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
                                    if (puja.doc?.accessType != 'free')
                                      CardBlurWidget(),
                                  ],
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
