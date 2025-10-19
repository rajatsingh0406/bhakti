import 'package:bhakti_bhav/src/application/audio/audio_player_controller.dart';
import 'package:bhakti_bhav/src/application/chalisa/chalisa_controller.dart';
import 'package:bhakti_bhav/src/application/home/home_controller.dart';
import 'package:bhakti_bhav/src/data/model/chalisa/single_chalisa_model.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_two_button_widget.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_appbar.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_cache_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

class ChalisaDetailScreen extends StatelessWidget {
  const ChalisaDetailScreen({super.key, required this.chalisaId});
  final String chalisaId;

  @override
  Widget build(BuildContext context) {
    final HomeController homeController = Get.find<HomeController>();
    final ChalisaController chalisaController = Get.find<ChalisaController>();
    final AudioPlayerController audioController =
        Get.find<AudioPlayerController>();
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
              child: FutureBuilder<SingleChalisaModel?>(
                future: homeController.fetchSingleChalisaData(chalisaId),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  } else if (!snapshot.hasData) {
                    return Center(child: Text('No Vrat data available'));
                  } else {
                    final chalisa = snapshot.data?.data;
                    debugPrint('this is the chalisa -- ${chalisa?.audioUrl}');
                    return Obx(() {
                      final isHindi = chalisaController.isHindi.value;
                      final fontSize = chalisaController.fontSize.value;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Obx(
                          //   () => CustomAppbar(
                          //     titleHindi: chalisa?.name?.hi,
                          //     titleEnglish: chalisa?.name?.en,
                          //     title: 'चालीसा (Chalisa)',
                          //     isHindi: chalisaController.isHindi.value,
                          //     onToggleLanguage:
                          //         chalisaController.toggleLanguage,
                          //     onResetFont: chalisaController.resetFont,
                          //     onIncreaseFont: chalisaController.increaseFont,
                          //   ),
                          // ),
                          CustomAppbar(
                            titleHindi: chalisa?.name?.hi,
                            titleEnglish: chalisa?.name?.en,
                            title: 'चालीसा (Chalisa)',
                            isHindi: chalisaController.isHindi.value,
                            onToggleLanguage: chalisaController.toggleLanguage,
                            onResetFont: chalisaController.resetFont,
                            onIncreaseFont: chalisaController.increaseFont,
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
                            secondText: isHindi ? 'चालीसा सुनें' : 'Listen',
                            audioUrl: chalisa?.audioUrl ?? '',
                            onFirstTap: () {
                              debugPrint('this is the share icon tap');
                              debugPrint(
                                'this is the share icon tap ------- $chalisaId',
                              );

                              final url =
                                  'https://bhaktibhav.app/chalisa/$chalisaId';
                              Share.share(
                                'Explore this chalisa with Bhakti Bhav 🏛️ $url',
                              );
                            },
                            onSecondTap: () {
                              if (chalisa?.audioUrl != null) {
                                final track = audioController.setTrack(
                                  id: '${chalisa?.id}',
                                  title: chalisa?.name?.hi ?? 'मंत्र',
                                  thumbnail: chalisa?.imageUrl ?? '',
                                  audioUrl: chalisa?.audioUrl ?? '',
                                  gif: '',
                                  liked: false,
                                );
                                audioController.play(track);
                              }
                              debugPrint(
                                'this is the katha icon tap --- ${chalisa?.audioUrl} --- ${chalisa?.name?.hi}',
                              );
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
                          //               horizontal: 20.sp,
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
                          //                 Gap(10.sp),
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
                          //               horizontal: 20.sp,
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
                          //                   'चालीसा सुनें',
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
                            // center the rendered HTML block
                            child: Html(
                              data: isHindi
                                  ? (chalisa?.text?.hi ?? '')
                                  : (chalisa?.text?.en ?? ''),
                              style: {
                                "body": Style(
                                  fontSize: FontSize(fontSize),
                                  textAlign: TextAlign.center,
                                ),
                                // ensure paragraphs are centered too
                                "p": Style(textAlign: TextAlign.center),
                                "br": Style(display: Display.none),
                              },
                              shrinkWrap: true,
                            ),
                          ),
                          Gap(10.h),
                          // Center(
                          //   child: Html(
                          //     data:
                          //         (isHindi
                          //                 ? (chalisa?.text?.hi ?? '')
                          //                 : (chalisa?.text?.en ?? ''))
                          //             .replaceAll(
                          //               RegExp(r'<br\s*/?>\s*<br\s*/?>'),
                          //               '',
                          //             ) // ✅ Remove double breaks
                          //             .replaceAll(
                          //               RegExp(r'\n\s*\n'),
                          //               '\n',
                          //             ) // ✅ Remove empty lines
                          //             .replaceAll(
                          //               RegExp(r'<p>\s*</p>'),
                          //               '',
                          //             ), // ✅ Remove empty paragraphs
                          //     style: {
                          //       "body": Style(
                          //         fontSize: FontSize(fontSize),
                          //         textAlign: TextAlign.center,
                          //       ),
                          //       "p": Style(textAlign: TextAlign.center),
                          //       "br": Style(display: Display.none),
                          //     },
                          //     shrinkWrap: true,
                          //   ),
                          // ),

                          // Obx(() {
                          //   final isHindi = chalisaController.isHindi.value;
                          //   final fontSize = chalisaController.fontSize.value;

                          //   return Center(
                          //     // center the rendered HTML block
                          //     child: Html(
                          //       data: isHindi
                          //           ? (chalisa?.text?.hi ?? '')
                          //           : (chalisa?.text?.en ?? ''),
                          //       style: {
                          //         "body": Style(
                          //           fontSize: FontSize(fontSize),
                          //           textAlign: TextAlign.center,
                          //         ),
                          //         // ensure paragraphs are centered too
                          //         "p": Style(textAlign: TextAlign.center),
                          //       },
                          //       // constrain width so center works on wide layouts
                          //       shrinkWrap: true,
                          //     ),
                          //   );
                          // }),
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
