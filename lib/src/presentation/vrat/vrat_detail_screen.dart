import 'package:bhakti_bhav/src/application/home/home_controller.dart';
import 'package:bhakti_bhav/src/application/katha/katha_controller.dart';
import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/data/model/katha/single_katha_model.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_appbar.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_cache_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class VratDetailScreen extends StatelessWidget {
  const VratDetailScreen({super.key, required this.kathaId});
  final String kathaId;

  @override
  Widget build(BuildContext context) {
    final HomeController homeController = Get.find<HomeController>();
    final KathaController kathaController = Get.find<KathaController>();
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
                                horizontal: 30.sp,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "प्रारम्भ:   ${formatDateTime(vrat?.time?.start ?? '')}",
                                    // style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Gap(5.h),
                                  Text(
                                    "समाप्त:   ${formatDateTime(vrat?.time?.end ?? '')}",
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          Gap(25.h),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 30.sp),
                            child: Row(
                              children: [
                                Expanded(
                                  child: InkWell(
                                    onTap: () {
                                      debugPrint('this is the share icon tap');
                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 24.sp,
                                        vertical: 10.sp,
                                      ),
                                      // width: 130.w,
                                      decoration: BoxDecoration(
                                        color: AppColor.mahroonColor,
                                        borderRadius: BorderRadius.circular(
                                          30.r,
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.share,
                                            color: AppColor.white,
                                          ),
                                          // Gap(5.sp),
                                          Text(
                                            'साझा करें',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                  color: AppColor.white,
                                                  fontSize: 16.sp,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                Gap(20.h),
                                Expanded(
                                  child: InkWell(
                                    onTap: () {
                                      debugPrint(
                                        'this is the katha icon tap --- ${vrat?.audioUrl} --- ${vrat?.mantra?.hi}',
                                      );
                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 24.sp,
                                        vertical: 10.sp,
                                      ),
                                      // width: 140.w,
                                      decoration: BoxDecoration(
                                        color: AppColor.mahroonColor,
                                        borderRadius: BorderRadius.circular(
                                          30.r,
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.music_note,
                                            color: AppColor.white,
                                          ),
                                          // Gap(5.sp),
                                          Text(
                                            'कथा सुनें',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                  color: AppColor.white,
                                                  fontSize: 16.sp,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Gap(25.h),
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
                            'पूजा विधि',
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
                            'पूजा सामग्री',
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  color: AppColor.textColor,
                                  fontSize: 18.sp,
                                  // fontWeight: FontWeight.bold,
                                ),
                          ),
                          Gap(10.h),
                          // isHindi
                          //     ? ListView.builder(
                          //         shrinkWrap: true,
                          //         itemCount: vrat?.pujaSamagri?.hi?.length ?? 0,
                          //         itemBuilder: (context, index) {
                          //           final pujaSamagri =
                          //               vrat?.pujaSamagri!.hi![index];

                          //           return Text(
                          //             '- $pujaSamagri',
                          //             style: Theme.of(context)
                          //                 .textTheme
                          //                 .bodyMedium
                          //                 ?.copyWith(
                          //                   fontSize: fontSize,
                          //                   fontWeight: FontWeight.w400,
                          //                 ),
                          //           );
                          //         },
                          //       )
                          //     : ListView.builder(
                          //         shrinkWrap: true,
                          //         itemCount: vrat?.pujaSamagri?.en?.length ?? 0,
                          //         itemBuilder: (context, index) {
                          //           final pujaSamagri =
                          //               vrat?.pujaSamagri!.en![index];

                          //           return Text(
                          //             '- $pujaSamagri',
                          //             style: Theme.of(context)
                          //                 .textTheme
                          //                 .bodyMedium
                          //                 ?.copyWith(
                          //                   fontSize: fontSize,
                          //                   fontWeight: FontWeight.w400,
                          //                 ),
                          //           );
                          //         },
                          //       ),

                          // Gap(30.h),

                          // a samagri as a nicely formatted bullet list.
                          Builder(
                            builder: (context) {
                              final List<String> source = isHindi
                                  ? (vrat?.pujaSamagri?.hi ?? [])
                                  : (vrat?.pujaSamagri?.en ?? []);

                              // If API returns a single comma-separated string, split it.
                              final List<String> items =
                                  <String>[
                                        for (final s in source)
                                          ...((s.contains(','))
                                              ? s.split(',')
                                              : [s]),
                                      ]
                                      .map((e) => e.trim())
                                      .where((e) => e.isNotEmpty)
                                      .toList();

                              if (items.isEmpty) {
                                return Text(
                                  isHindi
                                      ? 'कोई सामग्री उपलब्ध नहीं'
                                      : 'No items available',
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(
                                        fontSize: fontSize,
                                        fontWeight: FontWeight.w400,
                                      ),
                                );
                              }

                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: items.map((item) {
                                  return Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 6.h,
                                    ),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // bullet
                                        Padding(
                                          padding: EdgeInsets.only(top: 6.h),
                                          child: Container(
                                            width: 6.w,
                                            height: 6.w,
                                            decoration: BoxDecoration(
                                              color: AppColor.mahroonColor,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                        ),
                                        Gap(10.w),
                                        // item text
                                        Expanded(
                                          child: Text(
                                            item,
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                  fontSize: fontSize,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }).toList(),
                              );
                            },
                          ),
                          Gap(30.h),
                          Text(
                            'पूजा महत्व',
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  color: AppColor.textColor,
                                  fontSize: 18.sp,
                                  // fontWeight: FontWeight.bold,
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
                                    Icon(
                                      Icons.music_note,
                                      color: AppColor.white,
                                    ),
                                    Text(
                                      'आरती',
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
