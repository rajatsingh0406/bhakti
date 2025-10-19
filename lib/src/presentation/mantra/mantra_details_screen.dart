// ignore_for_file: deprecated_member_use

import 'package:bhakti_bhav/src/application/audio/audio_player_controller.dart';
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
    final AudioPlayerController audioController =
        Get.find<AudioPlayerController>();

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
              child: Column(
                children: [
                  FutureBuilder(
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
                                onToggleLanguage:
                                    mantraController.toggleLanguage,
                                onResetFont: mantraController.resetFont,
                                onIncreaseFont: mantraController.increaseFont,
                              ),
                              Gap(35.h),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 50.sp,
                                ),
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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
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
                                            InkWell(
                                              onTap: () {
                                                final trackId =
                                                    '${mantra?.id}_$index';
                                                final currentTrack =
                                                    audioController
                                                        .currentTrack;
                                                final isCurrentTrack =
                                                    currentTrack?.id == trackId;

                                                if (isCurrentTrack) {
                                                  audioController
                                                      .togglePlayPause();
                                                } else {
                                                  if (item?.audioUrl?.hi !=
                                                      null) {
                                                    final track = audioController
                                                        .setTrack(
                                                          id: trackId,
                                                          title:
                                                              item?.text?.hi ??
                                                              'मंत्र',
                                                          thumbnail:
                                                              mantra
                                                                  ?.imageUrl ??
                                                              '',
                                                          audioUrl: item!
                                                              .audioUrl!
                                                              .hi!,
                                                          gif: '',
                                                          liked: false,
                                                        );
                                                    audioController.play(track);
                                                  }
                                                }
                                              },
                                              child: Obx(() {
                                                final trackId =
                                                    '${mantra?.id}_$index';
                                                final currentTrack =
                                                    audioController
                                                        .currentTrack;
                                                final isCurrentTrack =
                                                    currentTrack?.id == trackId;
                                                final isPlaying =
                                                    audioController.isPlaying;
                                                final isLoading =
                                                    audioController.isLoading;

                                                return Container(
                                                  width: 36.sp,
                                                  height: 36.sp,
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color:
                                                        AppColor.mahroonColor,
                                                  ),
                                                  child:
                                                      (isCurrentTrack &&
                                                          isLoading)
                                                      ? SizedBox(
                                                          width: 20.sp,
                                                          height: 20.sp,
                                                          child: CircularProgressIndicator(
                                                            strokeWidth: 2,
                                                            valueColor:
                                                                AlwaysStoppedAnimation<
                                                                  Color
                                                                >(Colors.white),
                                                          ),
                                                        )
                                                      : Icon(
                                                          (isCurrentTrack &&
                                                                  isPlaying)
                                                              ? Icons.pause
                                                              : Icons
                                                                    .play_arrow,
                                                          size: 20.sp,
                                                          color: AppColor.white,
                                                        ),
                                                );
                                              }),
                                            ),
                                            Gap(10.sp),

                                            // ✅ Repeat Button - Only show for currently playing track
                                            Obx(() {
                                              final trackId =
                                                  '${mantra?.id}_$index';
                                              // final currentTrack =
                                              //     audioController.currentTrack;
                                              // final isCurrentTrack =
                                              //     currentTrack?.id == trackId;

                                              // if (isCurrentTrack) {
                                              return InkWell(
                                                onTap: () {
                                                  audioController.toggleRepeat(
                                                    trackId,
                                                  );
                                                },
                                                child: Container(
                                                  width: 36.sp,
                                                  height: 36.sp,
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color:
                                                        audioController
                                                            .isTrackRepeating(
                                                              trackId,
                                                            )
                                                        ? Colors.green.shade600
                                                        : AppColor.mahroonColor,
                                                    boxShadow:
                                                        audioController
                                                            .isTrackRepeating(
                                                              trackId,
                                                            )
                                                        ? [
                                                            BoxShadow(
                                                              color: Colors
                                                                  .green
                                                                  .withOpacity(
                                                                    0.4,
                                                                  ),
                                                              blurRadius: 10,
                                                              spreadRadius: 2,
                                                            ),
                                                          ]
                                                        : null,
                                                  ),
                                                  child: Icon(
                                                    Icons.repeat,
                                                    color: AppColor.white,
                                                    size: 20.sp,
                                                  ),
                                                ),
                                              );
                                            }),
                                          ],
                                        ),
                                      ],
                                    ),
                                  );
                                },
                                separatorBuilder: (context, index) =>
                                    Gap(10.sp),
                                itemCount: mantra?.mantras?.length ?? 0,
                              ),
                            ],
                          );
                        });
                      }
                    },
                  ),
                  // PersistentAudioPlayer(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
