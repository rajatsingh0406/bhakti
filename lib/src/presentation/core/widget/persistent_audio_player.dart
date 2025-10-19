// ignore_for_file: deprecated_member_use

import 'package:bhakti_bhav/src/application/audio/audio_player_controller.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class PersistentAudioPlayer extends StatelessWidget {
  const PersistentAudioPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    final AudioPlayerController audioController =
        Get.find<AudioPlayerController>();

    return Obx(() {
      if (!audioController.isPlayerVisible ||
          audioController.currentTrack == null) {
        return const SizedBox.shrink();
      }

      final track = audioController.currentTrack!;

      return SafeArea(
        child: Container(
          // margin: EdgeInsets.all(16.w),
          padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.orange.shade300, Colors.orange.shade400],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            // borderRadius: BorderRadius.circular(15.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ✅ Main Player Content
              Row(
                children: [
                  Image.asset(
                    'assets/newAssets/music_icon.png',
                    width: 20.w,
                    height: 20.w,
                  ),
                  Gap(10.sp),
                  Expanded(
                    child: Text(
                      track.title,
                      style: TextStyle(
                        color: AppColor.mahroonColor,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  // Spacer(),
                  Obx(() {
                    if (audioController.isLoading) {
                      return Container(
                        width: 40.w,
                        height: 40.w,
                        decoration: BoxDecoration(
                          color: AppColor.mahroonColor,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: SizedBox(
                            width: 20.w,
                            height: 20.w,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                            ),
                          ),
                        ),
                      );
                    }

                    return InkWell(
                      onTap: () => audioController.togglePlayPause(),
                      child: Container(
                        width: 40.w,
                        height: 40.w,
                        decoration: BoxDecoration(
                          color: AppColor.mahroonColor,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          audioController.isPlaying
                              ? Icons.pause
                              : Icons.play_arrow,
                          color: Colors.white,
                          size: 24.sp,
                        ),
                      ),
                    );
                  }),
                  Gap(10.sp),
                  InkWell(
                    onTap: () => audioController.reload(),
                    // () {
                    //   audioController.reload();
                    //   debugPrint('the reload');
                    // },
                    child: Container(
                      width: 40.w,
                      height: 40.w,
                      decoration: BoxDecoration(
                        color: AppColor.mahroonColor.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.replay,
                        color: AppColor.mahroonColor,
                        // size: 16.sp,
                      ),
                    ),
                  ),
                  Gap(10.sp),
                  InkWell(
                    onTap: () => audioController.stop(),
                    child: Container(
                      width: 40.w,
                      height: 40.w,
                      decoration: BoxDecoration(
                        color: AppColor.mahroonColor.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.close,
                        color: AppColor.mahroonColor,
                        // size: 16.sp,
                      ),
                    ),
                  ),
                ],
              ),
              Gap(8.h),

              // ✅ Progress Section
              Row(
                children: [
                  Obx(() {
                    return Text(
                      audioController.getFormattedTime(
                        audioController.position,
                      ),
                      style: TextStyle(
                        color: AppColor.mahroonColor,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    );
                  }),

                  // ✅ Progress Slider
                  Expanded(
                    flex: 2,
                    child: Obx(() {
                      return SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          trackHeight: 3.h,
                          thumbShape: RoundSliderThumbShape(
                            enabledThumbRadius: 6.r,
                          ),
                          overlayShape: RoundSliderOverlayShape(
                            overlayRadius: 12.r,
                          ),
                          activeTrackColor: AppColor.mahroonColor,
                          inactiveTrackColor: Colors.white.withOpacity(0.5),
                          thumbColor: AppColor.mahroonColor,
                          overlayColor: AppColor.mahroonColor.withOpacity(0.2),
                        ),
                        child: Slider(
                          value: audioController.progress.clamp(0.0, 1.0),
                          onChanged: (value) {
                            final newPosition = Duration(
                              milliseconds:
                                  (value *
                                          audioController
                                              .duration
                                              .inMilliseconds)
                                      .round(),
                            );
                            audioController.seek(newPosition);
                          },
                        ),
                      );
                    }),
                  ),

                  // ✅ Time Display
                  Obx(() {
                    return Text(
                      audioController.getFormattedTime(
                        audioController.duration,
                      ),
                      style: TextStyle(
                        color: AppColor.mahroonColor,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    );
                  }),

                  SizedBox(width: 8.w),

                  // ✅ Close Button
                ],
              ),
            ],
          ),
        ),
      );
    });
  }
}
