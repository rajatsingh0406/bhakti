import 'package:bhakti_bhav/src/application/home/home_controller.dart';
import 'package:bhakti_bhav/src/application/mantra/mantra_controller.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_appbar.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_cache_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class MantraDetailsScreen extends StatelessWidget {
  const MantraDetailsScreen({super.key, required this.mantraId});
  final String mantraId;

  @override
  Widget build(BuildContext context) {
    final HomeController homeController = Get.find<HomeController>();
    final MantraController mantraController = Get.find<MantraController>();
    debugPrint('this is the mantra id --- $mantraId');
    return Scaffold(
      // appBar: AppBar(title: const Text('Mantra Detail')),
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
            padding: EdgeInsets.symmetric(horizontal: 16.sp, vertical: 10.h),
            child: SingleChildScrollView(
              child: FutureBuilder(
                future: homeController.fetchSingleMantraData(mantraId),
                builder: (context, snapshot) {
                  // if(asyncSnapshot.connectionState)
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  } else if (!snapshot.hasData) {
                    return Center(child: Text('No Mantra data available'));
                  } else {
                    final mantra = snapshot.data?.data;
                    debugPrint('this is the mantra -- $mantra');

                    return Obx(() {
                      // final isHindi = mantraController.isHindi.value;
                      final fontSize = mantraController.fontSize.value;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomAppbar(
                            titleHindi: mantra?.name?.hi,
                            titleEnglish: mantra?.name?.en,
                            title: 'मंत्र (Mantra)',
                            calledFrom: 'mantra',
                            isHindi: mantraController.isHindi.value,
                            onToggleLanguage: mantraController.toggleLanguage,
                            onResetFont: mantraController.resetFont,
                            onIncreaseFont: mantraController.increaseFont,
                          ),
                          Gap(35.h),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 50.sp),
                            child: CustomCacheImage(
                              imageUrl: mantra?.imageUrl ?? '',
                              height: 250.h,
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                          ),
                          Gap(40.h),
                          ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              final item = mantra?.mantras?[index];
                              debugPrint(
                                'this is mantra --- ${item?.audioUrl?.hi ?? ''}',
                              );

                              return Container(
                                // height: 150.h,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: AppColor.boxColor,
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 20.sp,
                                  vertical: 10.sp,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Center(
                                      child: Text(
                                        '${item?.text?.hi}',
                                        textAlign: TextAlign.center,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: AppColor.textColor,
                                              fontSize: fontSize,
                                            ),
                                      ),
                                    ),
                                    Gap(10.h),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        // Image.asset(
                                        //   'assets/newAssets/circle_music.png',
                                        //   height: 40.sp,
                                        //   width: 40.sp,
                                        // ),
                                        // InkWell(
                                        //   onTap: () {
                                        //     if (item?.audioUrl != null) {
                                        //       mantraController.playMantra(
                                        //         item?.audioUrl?.hi ?? '',
                                        //       );
                                        //     }
                                        //   },
                                        //   child: Obx(
                                        //     () => Icon(
                                        //       mantraController.isPlaying.value
                                        //           ? Icons.pause_circle_filled
                                        //           : Icons.play_circle_fill,
                                        //       size: 40.sp,
                                        //       color: AppColor.mahroonColor,
                                        //     ),
                                        //   ),
                                        // ),
                                        InkWell(
                                          onTap: () {
                                            if (item?.audioUrl?.hi != null) {
                                              mantraController.playMantra(
                                                item!.audioUrl!.hi!,
                                                index,
                                              );
                                            }
                                          },
                                          child: Obx(
                                            () => Icon(
                                              (mantraController
                                                              .currentIndex
                                                              .value ==
                                                          index &&
                                                      mantraController
                                                          .isPlaying
                                                          .value)
                                                  ? Icons.pause_circle_filled
                                                  : Icons.play_circle_fill,
                                              size: 40.sp,
                                              color: AppColor.mahroonColor,
                                            ),
                                          ),
                                        ),

                                        Gap(10.sp),
                                        Image.asset(
                                          'assets/newAssets/suffel.png',
                                          height: 40.sp,
                                          width: 40.sp,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                            separatorBuilder: (context, index) => Gap(10.sp),
                            itemCount: mantra?.mantras?.length ?? 0,
                          ),
                        ],
                      );
                    });
                  }
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
