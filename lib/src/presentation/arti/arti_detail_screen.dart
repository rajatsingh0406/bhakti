import 'package:bhakti_bhav/src/application/arti/arti_controller.dart';
import 'package:bhakti_bhav/src/application/audio/audio_player_controller.dart';
import 'package:bhakti_bhav/src/data/model/arti/single_arti_model.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_two_button_widget.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_appbar.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_cache_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

class ArtiDetailScreen extends StatelessWidget {
  const ArtiDetailScreen({super.key, required this.artiId});
  final String artiId;

  @override
  Widget build(BuildContext context) {
    final ArtiController artiController = Get.find<ArtiController>();
    final AudioPlayerController audioController =
        Get.find<AudioPlayerController>();
    debugPrint('arti id in detail screen: $artiId');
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
            padding: EdgeInsets.symmetric(horizontal: 16.sp, vertical: 10.h),
            child: SingleChildScrollView(
              child: FutureBuilder<SingleArtiModel?>(
                future: artiController.fetchSingleChalisaData(artiId),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  } else if (!snapshot.hasData) {
                    return Center(child: Text('No Vrat data available'));
                  } else {
                    final chalisa = snapshot.data?.data;
                    return Obx(() {
                      final isHindi = artiController.isHindi.value;
                      final fontSize = artiController.fontSize.value;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Obx(
                            () => CustomAppbar(
                              titleHindi: chalisa?.name?.hi ?? '',
                              titleEnglish: chalisa?.name?.en ?? '',
                              title: 'आरती (Arti)',
                              isHindi: artiController.isHindi.value,
                              onToggleLanguage: artiController.toggleLanguage,
                              onResetFont: artiController.resetFont,
                              onIncreaseFont: artiController.increaseFont,
                            ),
                          ),
                          Gap(35.h),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 50.sp),
                            child: CustomCacheImage(
                              imageUrl: chalisa?.imageUrl ?? '',
                              height: 250.h,
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                          ),
                          CommonTwoButtonWidget(
                            firstText: isHindi ? 'शेयर करें' : 'Share',
                            secondText: isHindi ? 'आरती सुनें' : 'Arti',
                            audioUrl: chalisa?.audioUrl??'',
                            onFirstTap: () {
                              debugPrint('this is the share icon tap ------- $artiId');

                              final url = 'https://bhaktibhav.app/aarti/$artiId';
                              Share.share('Explore this story with Bhakti Bhav 🏛️ $url');
                            },
                            onSecondTap: () {

                              debugPrint(
                                'this is the katha icon tap --- ${chalisa?.audioUrl} --- ${chalisa?.name?.hi}',
                              );
                               if (chalisa?.audioUrl !=
                                                    null) {
                                                  final track = audioController
                                                      .setTrack(
                                                        id: '${chalisa?.id}',
                                                        title:
                                                            chalisa?.name?.hi ??
                                                            'मंत्र',
                                                        thumbnail:
                                                            chalisa?.imageUrl ??
                                                            '',
                                                        audioUrl:
                                                            chalisa?.audioUrl??'',
                                                        gif: '',
                                                        liked: false,
                                                      );
                                                  audioController.play(track);
                                                }
                            },
                          ),
                          // Gap(25.h),
                          // Padding(
                          //   padding: EdgeInsets.symmetric(horizontal: 30.sp),
                          //   child: Row(
                          //     children: [
                          //       Expanded(
                          //         child: InkWell(
                          //           onTap: () {
                          //             debugPrint('this is the share icon tap');
                          //           },
                          //           child: Container(
                          //             padding: EdgeInsets.symmetric(
                          //               horizontal: 24.sp,
                          //               vertical: 10.sp,
                          //             ),
                          //             // width: 130.w,
                          //             decoration: BoxDecoration(
                          //               color: AppColor.mahroonColor,
                          //               borderRadius: BorderRadius.circular(
                          //                 30.r,
                          //               ),
                          //             ),
                          //             child: Row(
                          //               children: [
                          //                 Icon(
                          //                   Icons.share,
                          //                   color: AppColor.white,
                          //                 ),
                          //                 // Gap(5.sp),
                          //                 Text(
                          //                   'शेयर करें',
                          //                   style: Theme.of(context)
                          //                       .textTheme
                          //                       .bodyMedium
                          //                       ?.copyWith(
                          //                         color: AppColor.white,
                          //                         fontSize: 16.sp,
                          //                       ),
                          //                 ),
                          //               ],
                          //             ),
                          //           ),
                          //         ),
                          //       ),
                          //       Gap(10.h),
                          //       Expanded(
                          //         child: InkWell(
                          //           onTap: () {
                          //             debugPrint('this is the audio icon tap');
                          //           },
                          //           child: Container(
                          //             padding: EdgeInsets.symmetric(
                          //               horizontal: 24.sp,
                          //               vertical: 10.sp,
                          //             ),
                          //             // width: 140.w,
                          //             decoration: BoxDecoration(
                          //               color: AppColor.mahroonColor,
                          //               borderRadius: BorderRadius.circular(
                          //                 30.r,
                          //               ),
                          //             ),
                          //             child: Row(
                          //               children: [
                          //                 Icon(
                          //                   Icons.music_note,
                          //                   color: AppColor.white,
                          //                 ),
                          //                 // Gap(5.sp),
                          //                 Text(
                          //                   'आरती सुनें',
                          //                   style: Theme.of(context)
                          //                       .textTheme
                          //                       .bodyMedium
                          //                       ?.copyWith(
                          //                         color: AppColor.white,
                          //                         fontSize: 16.sp,
                          //                       ),
                          //                 ),
                          //               ],
                          //             ),
                          //           ),
                          //         ),
                          //       ),
                          //     ],
                          //   ),
                          // ),
                          // Gap(10.h),
                          Center(
                            child: Html(
                              data: isHindi
                                  ? (chalisa?.description?.hi ?? '')
                                  : (chalisa?.description?.en ?? ''),
                              style: {
                                "body": Style(
                                  fontSize: FontSize(fontSize),
                                  textAlign: TextAlign.center,
                                ),
                                "p": Style(textAlign: TextAlign.center),
                                "br": Style(display: Display.none),
                              },
                            ),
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
