// ignore_for_file: deprecated_member_use

import 'package:bhakti_bhav/l10n/app_localizations.dart';
import 'package:bhakti_bhav/src/application/home/home_controller.dart';
import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/presentation/calendar/calendar_screen.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_app_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController homeController = Get.find<HomeController>();

//     Map<String, dynamic> wallpaperData = {
//       "id": "shiva_1",
//       "imageUrl":
//           "https://religious-app.s3.ap-south-1.amazonaws.com/wallpaper/shiv/lord-shiva.png",
//       "godName": "shiva",
//       "likes": 0,
//       "downloads": 0,
//       "views": 0,
//       "createdAt": DateTime.now().toUtc().toIso8601String(),
//     };
//     Future<void> uploadWallpaperData() async {
//       try {
//         await FirebaseFirestore.instance.collection('wallpapers').add(wallpaperData);
//         print("✅ wallpaper data uploaded successfully");
//       } catch (e) {
//         print("❌ Error uploading wallpaper data: $e");
//       }
//     }

//     Future<void> uploadAllWallpapers(List<Map<String, dynamic>> wallpapers) async {
//   try {
//     WriteBatch batch = FirebaseFirestore.instance.batch();

//     for (var wallpaper in wallpapers) {
//       // Create new document with auto-generated ID
//       DocumentReference docRef =
//           FirebaseFirestore.instance.collection('wallpapers').doc();

//       // Save Firestore-generated ID into data
//       wallpaper["id"] = docRef.id;

//       // Add to batch
//       batch.set(docRef, wallpaper);
//     }

//     await batch.commit();
//     print("✅ All wallpapers uploaded successfully with Firestore doc IDs saved");
//   } catch (e) {
//     print("❌ Error uploading wallpapers: $e");
//   }
// }

    return Scaffold(
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () async {
      //     await uploadAllWallpapers(wallpapers);
      //   },
      //   backgroundColor: AppColor.red,
      //   child: Icon(Icons.add, color: AppColor.white),
      // ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/home_page.png'),
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.sp, vertical: 10.sp),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Gap(10.h),
                  CommonAppHeader(calledFrom: 'home'),
                  Gap(30.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 30.sp),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 14.sp,
                        vertical: 14.sp,
                      ),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColor.boxColor.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(15.r),
                        border: Border.all(
                          color: AppColor.boxBorderColor,
                          width: 2.sp,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    '${AppLocalizations.of(context)!.day}:',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: AppColor.black,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 16.sp,
                                        ),
                                  ),
                                  Gap(10.w),
                                  Text(
                                    AppLocalizations.of(context)!.saturday,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: AppColor.black,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 16.sp,
                                        ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Text(
                                    '${AppLocalizations.of(context)!.nakshatra}:',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: AppColor.black,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 16.sp,
                                        ),
                                  ),
                                  Gap(10.w),
                                  Text(
                                    AppLocalizations.of(context)!.vishakha,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: AppColor.black,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 16.sp,
                                        ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Text(
                                    '${AppLocalizations.of(context)!.yoga}:',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: AppColor.black,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 16.sp,
                                        ),
                                  ),
                                  Gap(10.w),
                                  Text(
                                    AppLocalizations.of(context)!.vyapat,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: AppColor.black,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 16.sp,
                                        ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          // Spacer(),
                          // Gap(30.sp),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    '${AppLocalizations.of(context)!.date}:',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: AppColor.black,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 16.sp,
                                        ),
                                  ),
                                  Gap(10.w),
                                  Text(
                                    AppLocalizations.of(context)!.saptami,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: AppColor.black,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 16.sp,
                                        ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Text(
                                    '${AppLocalizations.of(context)!.karana}:',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: AppColor.black,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 16.sp,
                                        ),
                                  ),
                                  Gap(10.w),
                                  Text(
                                    AppLocalizations.of(context)!.bav,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: AppColor.black,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 16.sp,
                                        ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Text(
                                    '${AppLocalizations.of(context)!.zodiac}:',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: AppColor.black,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 16.sp,
                                        ),
                                  ),
                                  Gap(10.w),
                                  Text(
                                    AppLocalizations.of(context)!.scorpio,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: AppColor.black,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 16.sp,
                                        ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Gap(20.h),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 50.sp,
                      vertical: 35.sp,
                    ),
                    child: InkWell(
                      onTap: () {
                        Get.toNamed(Routes.rashifal);
                      },
                      child: Container(
                        // height: 40.h,
                        padding: EdgeInsets.symmetric(
                          horizontal: 28.sp,
                          vertical: 5.sp,
                        ),
                        decoration: BoxDecoration(
                          color: AppColor.mahroonColor,
                          borderRadius: BorderRadius.circular(24.r),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/rasifal.png',
                              height: 36.h,
                              width: 36.w,
                            ),
                            Gap(10.sp),
                            Text(
                              AppLocalizations.of(context)!.todayHoroscope,
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: AppColor.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18.sp,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  StreamBuilder(
                    stream: homeController.fetchFeatureCategory(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(child: CircularProgressIndicator());
                      }
                      if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      }
                      final featureCategories = snapshot.data ?? [];
                      return Row(
                        spacing: 15.sp,
                        children: featureCategories.map((category) {
                          return Expanded(
                            child: InkWell(
                              onTap: () {
                                // Handle category tap
                                debugPrint(
                                  'Category tapped: ${category.title}',
                                );
                                if (category
                                        .title['${Get.locale?.languageCode}'] ==
                                    'हिन्दी कैलेंडर') {
                                  Get.to(() => CalendarScreen());
                                }
                                if (category
                                        .title['${Get.locale?.languageCode}'] ==
                                    'व्रत कथा') {
                                  Get.toNamed('/vrat');
                                }
                                if (category
                                        .title['${Get.locale?.languageCode}'] ==
                                    'जप माला') {
                                  Get.toNamed('/japmala');
                                }
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 15.sp,
                                  vertical: 10.sp,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColor.mahroonColor,
                                  borderRadius: BorderRadius.circular(15.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColor.black.withOpacity(0.25),
                                      blurRadius: 4.r,
                                      offset: Offset(0, 2.h),
                                    ),
                                  ],
                                ),

                                child: Column(
                                  children: [
                                    Image.asset(
                                      category.imageUrl,
                                      height: 40.sp,
                                      width: 40.sp,
                                    ),
                                    Gap(5.sp),
                                    Text(
                                      category.title['${Get.locale?.languageCode}'] ??
                                          '',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            color: AppColor.white,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 14.sp,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),
                  Gap(20.h),
                  InkWell(
                    onTap: () {
                      Get.toNamed(Routes.wallpaper);
                    },
                    child: Stack(
                      children: [
                        Image.asset(
                          'assets/images/wallpaper_backgroud.png',
                          width: double.infinity,
                          height: 90.h,
                        ),
                        SizedBox(
                          height: 90.h,
                          child: Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Image.asset(
                                  'assets/images/wallpaper.png',
                                  height: 40.sp,
                                  width: 40.sp,
                                ),
                                Gap(20.sp),
                                Text(
                                  'वॉलपेपर',
                                  style: Theme.of(context).textTheme.bodyLarge
                                      ?.copyWith(
                                        color: AppColor.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20.sp,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Gap(40.h),
                  // Gap(10.sp),
                  Row(
                    children: [
                      Expanded(
                        child: StreamBuilder(
                          stream: homeController.fetchThoughts(),
                          builder: (context, asyncSnapshot) {
                            if (asyncSnapshot.connectionState ==
                                ConnectionState.waiting) {
                              return Center(child: CircularProgressIndicator());
                            }
                            if (asyncSnapshot.hasError) {
                              return Center(
                                child: Text('Error: ${asyncSnapshot.error}'),
                              );
                            }
                            final thoughts = asyncSnapshot.data ?? [];
                            return Container(
                              // height: 100.h,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: AppColor.boxColor.withOpacity(0.6),
                                borderRadius: BorderRadius.circular(15.r),
                              ),
                              padding: EdgeInsets.symmetric(
                                horizontal: 10.sp,
                                vertical: 10.sp,
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Text(
                                        'आज का सुविचार',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              color: AppColor.mahroonColor,
                                              fontWeight: FontWeight.w400,
                                              fontSize: 16.sp,
                                            ),
                                      ),
                                      Gap(20.w),
                                      Image.asset(
                                        'assets/images/sun.png',
                                        height: 50.sp,
                                        width: 50.sp,
                                      ),
                                    ],
                                  ),

                                  // Gap(10.h),
                                  Image.asset('assets/images/flower_line.png'),
                                  // Gap(10.h),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 5.sp,
                                    ),
                                    child: Center(
                                      child: Text(
                                        thoughts.isNotEmpty
                                            ? thoughts.first.thought ?? ''
                                            : 'अपने धर्म का पालन करना ही सबसे बड़ा धर्म है।',
                                        textAlign: TextAlign.center,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              color: AppColor.mahroonColor,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 20.sp,
                                            ),
                                      ),
                                    ),
                                  ),
                                  Gap(10.h),
                                  Text(
                                    thoughts.isNotEmpty
                                        ? ' - ${thoughts.first.author ?? ''}'
                                        : ' - रवीन्द्रनाथ टैगोर',
                                    style: Theme.of(context).textTheme.bodySmall
                                        ?.copyWith(
                                          color: AppColor.mahroonColor,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 14.sp,
                                        ),
                                  ),

                                  Gap(10.h),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        'assets/images/share.png',
                                        height: 24.sp,
                                        width: 24.sp,
                                      ),
                                      Gap(20.w),
                                      Image.asset(
                                        'assets/images/whatsapp.png',
                                        height: 24.sp,
                                        width: 24.sp,
                                      ),
                                      Gap(20.w),
                                      Image.asset(
                                        'assets/images/pdf.png',
                                        height: 24.sp,
                                        width: 24.sp,
                                      ),
                                    ],
                                  ),

                                  // You can replace this Container with an actual ad widget
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      Gap(10.sp),
                      // Column(
                      //   children: [
                      //     Text(
                      //       'पूजा करो!',
                      //       style: Theme.of(context).textTheme.bodyMedium
                      //           ?.copyWith(
                      //             color: AppColor.mahroonColor,
                      //             fontWeight: FontWeight.w500,
                      //             fontSize: 18.sp,
                      //           ),
                      //     ),
                      //     Image.asset(
                      //       'assets/images/swastik.png',
                      //       height: 100.sp,
                      //       width: 100.sp,
                      //     ),
                      //     Gap(20.h),
                      //     Container(
                      //       decoration: BoxDecoration(
                      //         color: AppColor.mahroonColor,
                      //         borderRadius: BorderRadius.circular(15.r),
                      //       ),
                      //       padding: EdgeInsets.symmetric(
                      //         horizontal: 15.sp,
                      //         vertical: 5.sp,
                      //       ),
                      //       child: Center(
                      //         child: Text(
                      //           'CLICK HERE',
                      //           style: Theme.of(context).textTheme.bodyMedium
                      //               ?.copyWith(
                      //                 color: AppColor.white,
                      //                 fontWeight: FontWeight.w500,
                      //                 fontSize: 14.sp,
                      //               ),
                      //         ),
                      //       ),
                      //     ),
                      //   ],
                      // ),
                    ],
                  ),
                  Gap(30.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
