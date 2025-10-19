import 'package:bhakti_bhav/src/application/audio/audio_player_controller.dart';
import 'package:bhakti_bhav/src/application/home/home_controller.dart';
import 'package:bhakti_bhav/src/application/katha/katha_controller.dart';
import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/data/model/katha/single_katha_model.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_two_button_widget.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_appbar.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_cache_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

class VratDetailScreen extends StatelessWidget {
  const VratDetailScreen({super.key, required this.kathaId});
  final String kathaId;

  @override
  Widget build(BuildContext context) {
    final HomeController homeController = Get.find<HomeController>();
    final KathaController kathaController = Get.find<KathaController>();
    final AudioPlayerController audioController =
        Get.find<AudioPlayerController>();
    String formatDateTime(String isoTime) {
      DateTime dateTime = DateTime.parse(isoTime).toLocal();
      return DateFormat("hh:mm a dd-MM-yyyy").format(dateTime);
    }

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
              child: FutureBuilder<SingleKathaModel?>(
                future: homeController.fetchSingleKathaData(kathaId),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  } else if (!snapshot.hasData) {
                    return Center(child: Text('No Vrat data available'));
                  } else {
                    final vrat = snapshot.data?.data!;
                    // final String timeJson = vrat?.time ?? '';
                    // final timeMap = json.decode(timeJson);
                    // final mantra = json.decode(vrat?.mantra ?? '');

                    return Obx(() {
                      final isHindi = kathaController.isHindi.value;
                      final fontSize = kathaController.fontSize.value;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomAppbar(
                            titleHindi: vrat?.name?.hi,
                            titleEnglish: vrat?.name?.en,
                            title: 'व्रत कथा (Vrat Katha)',
                            isHindi: isHindi,
                            onToggleLanguage: () {
                              kathaController.toggleLanguage();
                            },
                            onResetFont: kathaController.resetFont,
                            onIncreaseFont: kathaController.increaseFont,
                          ),
                          Gap(35.h),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 50.sp),
                            child: CustomCacheImage(
                              imageUrl: vrat?.imageUrl ?? '',
                              height: 250.h,
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                          ),
                          Gap(25.h),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 40.sp),
                            child: Container(
                              // height: 100.h,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: AppColor.mahroonColor,
                                  width: 2.sp,
                                ),
                                color: AppColor.lightOrange,
                                borderRadius: BorderRadius.circular(15.r),
                              ),
                              padding: EdgeInsets.symmetric(
                                vertical: 15.sp,
                                horizontal: 20.sp,
                              ),
                              child: Column(
                                // crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    isHindi
                                        ? "प्रारम्भ:   ${formatDateTime(vrat?.time?.start ?? '')}"
                                        : "Start:   ${formatDateTime(vrat?.time?.start ?? '')}",
                                    // style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                  ),
                                  Gap(5.h),
                                  Text(
                                    isHindi
                                        ? "समाप्त:   ${formatDateTime(vrat?.time?.end ?? '')}"
                                        : "End:   ${formatDateTime(vrat?.time?.end ?? '')}",
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                    // TextStyle(
                                    //   fontSize: 14.sp,
                                    //   fontWeight: FontWeight.w500,
                                    // ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          CommonTwoButtonWidget(
                            firstText: isHindi ? 'शेयर करें' : 'Share',
                            secondText: isHindi ? 'कथा सुनें' : 'Listen',
                            audioUrl: vrat?.audioUrl ?? '',
                            // onFirstTap: () {
                            //   debugPrint('this is the share icon tap');
                            // },
                              onFirstTap: () {
                              debugPrint('this is the share icon tap');
                              debugPrint(
                                'this is the share icon tap ------- ${vrat?.id}',
                              );

                              final url =
                                  'https://bhaktibhav.app/chalisa/${vrat?.id}';
                              Share.share(
                                'Explore this chalisa with Bhakti Bhav 🏛️ $url',
                              );
                            },
                            
                            onSecondTap: () {
                              debugPrint(
                                'this is the katha icon tap --- ${vrat?.audioUrl} --- ${vrat?.mantra?.hi}',
                              );
                              if (vrat?.audioUrl != null) {
                                final track = audioController.setTrack(
                                  id: '${vrat?.id}',
                                  title: vrat?.name?.hi ?? 'मंत्र',
                                  thumbnail: vrat?.imageUrl ?? '',
                                  audioUrl: vrat?.audioUrl ?? '',
                                  gif: '',
                                  liked: false,
                                );
                                audioController.play(track);
                              }
                            },
                          ),
                          Center(
                            child: Text(
                              '" ${vrat?.mantra?.hi ?? ''} "',
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: AppColor.textColor,
                                    fontSize: 20.sp,
                                  ),
                            ),
                          ),
                          Gap(30.h),
                          Text(
                            isHindi ? 'पूजा विधि' : 'Puja Vidhi',
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  color: AppColor.textColor,
                                  fontSize: 18.sp,
                                  // fontWeight: FontWeight.bold,
                                ),
                          ),
                          Gap(10.h),

                          Text(
                            isHindi
                                ? vrat?.pujaVidhi?.hi ?? ''
                                : vrat?.pujaVidhi?.en ?? '',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  fontSize: fontSize,
                                  fontWeight: FontWeight.w400,
                                ),
                          ),
                          Gap(30.h),
                          Text(
                            isHindi ? 'पूजा सामग्री' : 'Puja Samagri',
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  color: AppColor.textColor,
                                  fontSize: 18.sp,
                                  // fontWeight: FontWeight.bold,
                                ),
                          ),
                          Gap(10.h),
                          isHindi
                              ? ListView.builder(
                                  shrinkWrap: true,
                                  itemCount: vrat?.pujaSamagri?.hi?.length ?? 0,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    final pujaSamagri =
                                        vrat?.pujaSamagri!.hi![index];

                                    return Text(
                                      '- $pujaSamagri',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            fontSize: fontSize,
                                            fontWeight: FontWeight.w400,
                                          ),
                                    );
                                  },
                                )
                              : ListView.builder(
                                  shrinkWrap: true,
                                  itemCount: vrat?.pujaSamagri?.en?.length ?? 0,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    final pujaSamagri =
                                        vrat?.pujaSamagri!.en![index];

                                    return Text(
                                      '- $pujaSamagri',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            fontSize: fontSize,
                                            fontWeight: FontWeight.w400,
                                          ),
                                    );
                                  },
                                ),
                          Gap(30.h),
                          Text(
                            isHindi ? 'कथा' : 'Katha',
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  color: AppColor.textColor,
                                  fontSize: 18.sp,
                                ),
                          ),
                          // Gap(10.h),
                          Html(
                            data: isHindi
                                ? vrat?.pujaMahatva?.hi ?? ''
                                : vrat?.pujaMahatva?.en ?? '',
                            style: {
                              "body": Style(
                                fontSize: FontSize(fontSize),
                                fontWeight: FontWeight.w400,
                              ),
                            },
                          ),
                          Gap(10.h),
                          Center(
                            child: InkWell(
                              onTap: () {
                                debugPrint('this is the arti icon tap');
                                debugPrint('arti id: ${vrat?.artiId}');
                                if (vrat?.artiId == null) {
                                  Fluttertoast.showToast(
                                    msg: 'No Arti available',
                                  );
                                  return;
                                  // .showToast(msg: 'No Arti available');
                                }
                                Get.toNamed(
                                  Routes.singleArti,
                                  arguments: {'page': vrat?.artiId},
                                );
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 24.sp,
                                  vertical: 10.sp,
                                ),
                                width: 120.w,
                                decoration: BoxDecoration(
                                  color: AppColor.mahroonColor,
                                  borderRadius: BorderRadius.circular(30.r),
                                ),
                                child: Row(
                                  children: [
                                    Image.asset(
                                      'assets/newAssets/music_icon.png',
                                      width: 20.w,
                                      height: 20.h,
                                      color: AppColor.white,
                                    ),
                                    Gap(5.sp),
                                    Text(
                                      isHindi ? 'आरती' : 'Aarti',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            color: AppColor.white,
                                            fontSize: 18.sp,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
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
