// ignore_for_file: deprecated_member_use

import 'package:bhakti_bhav/l10n/app_localizations.dart';
import 'package:bhakti_bhav/src/application/home/home_controller.dart';
import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/data/model/home/day_thought_model.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/string_constant.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_app_header.dart';
import 'package:bhakti_bhav/src/presentation/home/widget/danik_patra_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
            padding: EdgeInsets.symmetric(vertical: 10.sp),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Gap(10.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.sp),
                    child: CommonAppHeader(calledFrom: 'home'),
                  ),
                  Gap(30.h),
                  DanikPatraWidget(),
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
                          color: AppColor.transparentColor,
                          borderRadius: BorderRadius.circular(30.r),
                          border: Border.all(
                            color: AppColor.borderColor,
                            // width: 2.sp,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/newAssets/chalisa.png',
                              height: 40.h,
                              width: 40.w,
                            ),
                            Gap(15.sp),
                            Column(
                              children: [
                                Text(
                                  AppLocalizations.of(context)!.todayHoroscope,
                                  style: Theme.of(context).textTheme.bodyLarge
                                      ?.copyWith(
                                        color: AppColor.textColor,
                                        fontWeight: FontWeight.normal,
                                        fontSize: 18.sp,
                                      ),
                                ),
                                Text(
                                  '(Aaj ka Rashifal)',
                                  style: Theme.of(context).textTheme.bodyLarge
                                      ?.copyWith(
                                        color: AppColor.textColor,
                                        fontWeight: FontWeight.normal,
                                        fontSize: 16.sp,
                                      ),
                                ),
                              ],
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
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.sp),
                        child: GridView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                mainAxisSpacing: 20.h,
                                crossAxisSpacing: 15.w,
                                // childAspectRatio: 0.95,
                              ),
                          itemBuilder: (context, index) {
                            final category = featureCategories[index];
                            return InkWell(
                              onTap: () async {
                                // Handle category tap

                                void openCategory() {
                                  final title =
                                      category
                                          .title['${Get.locale?.languageCode}'] ??
                                      '';
                                  if (title == 'हिन्दी कैलेंडर') {
                                    Get.toNamed(Routes.calendar);
                                  } else if (title == 'कथा') {
                                    Get.toNamed(Routes.kathaCategory);
                                  } else if (title == 'जप माला') {
                                    Get.toNamed('/japmala');
                                  } else if (title == 'मंत्र') {
                                    Get.toNamed(Routes.mantra);
                                  } else if (title == 'चालीसा') {
                                    Get.toNamed(Routes.chalisa);
                                  } else {
                                    debugPrint('Open category: $title');
                                    Get.toNamed(Routes.arti);
                                  }
                                }

                                // final bool isPaid =
                                //     category.isPaid ??
                                //     false; // set true to test paid flow
                                // if (!isPaid) {
                                //   openCategory();
                                //   return;
                                // }
                                // openCategory();

                                final loggedIn = await homeController
                                    .checkLoggedIn();
                                final subscribed = await homeController
                                    .checkSubscription();

                                debugPrint('Logged in status: $loggedIn');
                                debugPrint('Subscription status: $subscribed');

                                if (loggedIn && subscribed) {
                                  openCategory();
                                  return;
                                }

                                if (loggedIn && !subscribed) {
                                  Get.defaultDialog(
                                    title: 'Subscription Required',
                                    middleText:
                                        'Please subscribe to access this feature.',
                                    textConfirm: 'Subscribe',
                                    textCancel: 'Cancel',
                                    onConfirm: () {
                                      Get.back();
                                      Get.toNamed(Routes.subscriptionScreen);
                                    },
                                  );
                                  return;
                                }

                                // not logged in
                                Get.defaultDialog(
                                  title: 'Login Required',
                                  middleText:
                                      'Please log in to access this feature.',
                                  textConfirm: 'Login',
                                  textCancel: 'Cancel',
                                  onConfirm: () {
                                    Get.back();
                                    Get.toNamed(Routes.login);
                                  },
                                );
                              },
                              child: Container(
                                // padding: EdgeInsets.symmetric(
                                //   horizontal: 10.sp,
                                //   vertical: 10.sp,
                                // ),
                                decoration: BoxDecoration(
                                  color: AppColor.white,
                                  borderRadius: BorderRadius.circular(15.r),
                                  border: Border.all(
                                    color: AppColor.borderColor,
                                    width: 1.sp,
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
                                  children: [
                                    Gap(10.h),
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 10.sp,
                                      ),
                                      child: Image.asset(
                                        category.imageUrl,
                                        height: 40.sp,
                                        width: 40.sp,
                                      ),
                                    ),
                                    Gap(5.sp),
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 10.sp,
                                      ),
                                      child: Text(
                                        category.title['${Get.locale?.languageCode}'] ??
                                            '',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              color: AppColor.textColor,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14.sp,
                                            ),
                                      ),
                                    ),
                                    // Gap(5.h),
                                    Text(
                                      "(${category.title['en'] ?? ''})",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            color: AppColor.textColor,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 12.sp,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                          itemCount: featureCategories.length,
                        ),
                      );
                    },
                  ),
                  Gap(40.h),
                  InkWell(
                    onTap: () {
                      Get.toNamed(Routes.wallpaper);
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.sp),
                      child: Container(
                        height: 80.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [AppColor.gradient1, AppColor.gradient2],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(15.r),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 20.sp),
                        child: Row(
                          children: [
                            Image.asset('assets/newImages/phone_rotate.png'),
                            Spacer(),
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 10.sp),
                              child: Column(
                                children: [
                                  Text(
                                    'वॉलपेपर',
                                    style: Theme.of(context).textTheme.bodyLarge
                                        ?.copyWith(
                                          color: AppColor.textColor,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 24.sp,
                                        ),
                                  ),
                                  Text(
                                    '(wallpaper)',
                                    style: Theme.of(context).textTheme.bodyLarge
                                        ?.copyWith(
                                          color: AppColor.textColor,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 18.sp,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            Spacer(),
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 20.sp),
                              child: Image.asset(
                                'assets/newImages/krishna_flute.png',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  Gap(40.h),
                  // Gap(10.sp),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.sp),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          // flex: 3,
                          child: FutureBuilder<DayThoughtModel?>(
                            future: homeController.fetchDayThoughtData(),
                            builder: (context, asyncSnapshot) {
                              if (asyncSnapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return Center(
                                  child: CircularProgressIndicator(),
                                );
                              }
                              if (asyncSnapshot.hasError) {
                                return Center(
                                  child: Text('Error: ${asyncSnapshot.error}'),
                                );
                              }
                              final thoughts = asyncSnapshot.data?.data;
                              return Container(
                                // height: 100.h,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: AppColor.boxColor,
                                  borderRadius: BorderRadius.circular(15.r),
                                ),
                                // padding: EdgeInsets.symmetric(
                                //   horizontal: 10.sp,
                                //   // vertical: 10.sp,
                                // ),
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Image.asset(
                                      'assets/newAssets/flower_bg.png',
                                      // height: 40.sp,
                                      // width: 50.sp,
                                    ),

                                    Column(
                                      children: [
                                        Gap(30.h),
                                        // Image.asset('assets/images/flower_line.png'),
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
                                        Gap(20.h),
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 25.sp,
                                          ),
                                          child: Center(
                                            child: Text(
                                              thoughts?.thought?.hi ?? '',
                                              // thoughts.isNotEmpty
                                              //     ? thoughts.first.thought ?? ''
                                              //     : 'अपने धर्म का पालन करना ही सबसे बड़ा धर्म है।',
                                              textAlign: TextAlign.center,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium
                                                  ?.copyWith(
                                                    color:
                                                        AppColor.mahroonColor,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 16.sp,
                                                  ),
                                            ),
                                          ),
                                        ),
                                        Gap(10.h),
                                        Text(
                                          // thoughts.isNotEmpty
                                          //     ? ' - ${thoughts.first.author ?? ''}'
                                          //     : ' - रवीन्द्रनाथ टैगोर',
                                          thoughts?.author?.hi != null
                                              ? ' - ${thoughts?.author?.hi ?? ''}'
                                              : '',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                                color: AppColor.mahroonColor,
                                                fontWeight: FontWeight.w400,
                                                fontSize: 14.sp,
                                              ),
                                        ),

                                        Gap(10.h),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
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
                                            // Gap(20.w),
                                            // Image.asset(
                                            //   'assets/images/pdf.png',
                                            //   height: 24.sp,
                                            //   width: 24.sp,
                                            // ),
                                          ],
                                        ),
                                        Gap(10.h),
                                      ],
                                    ),
                                    Positioned(
                                      top: 0,
                                      left: 0,
                                      child: Image.asset(
                                        'assets/newAssets/bell.png',
                                        height: 100.sp,
                                        // width: 40.sp,
                                      ),
                                    ),
                                    Positioned(
                                      top: 20.sp,
                                      right: 10.sp,
                                      child: Image.asset(
                                        'assets/newAssets/om.png',
                                        // height: 100.sp,
                                        width: 40.sp,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                        Gap(10.sp),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'पूजा करो!',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: AppColor.textColor,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 18.sp,
                                  ),
                            ),
                            Gap(10.h),
                            Image.asset(
                              'assets/newAssets/temple.png',
                              height: 100.sp,
                              width: 100.sp,
                            ),
                            Gap(20.h),
                            Container(
                              width: 120.w,
                              decoration: BoxDecoration(
                                color: AppColor.mahroonColor,
                                borderRadius: BorderRadius.circular(30.r),
                              ),
                              padding: EdgeInsets.symmetric(
                                horizontal: 5.sp,
                                vertical: 8.sp,
                              ),
                              child: Row(
                                children: [
                                  Image.asset('assets/newAssets/diya_left.png'),
                                  Gap(5.w),
                                  Text(
                                    'Click Here',
                                    style: Theme.of(context).textTheme.bodySmall
                                        ?.copyWith(
                                          color: AppColor.white,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12.sp,
                                        ),
                                  ),
                                  Gap(5.w),
                                  // Spacer(),
                                  Image.asset(
                                    'assets/newAssets/diya_right.png',
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Gap(40.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () {
                          // Handle Facebook tap
                          launchUrl(
                            Uri.parse(StringConstant.facebookUrl),
                            mode: LaunchMode.externalApplication,
                          );
                        },
                        child: Image.asset(
                          'assets/newAssets/fb.png',
                          height: 36.h,
                          width: 36.h,
                        ),
                      ),
                      Gap(10.w),
                      InkWell(
                        onTap: () {
                          // Handle Instagram tap
                          launchUrl(
                            Uri.parse(StringConstant.instagramUrl),
                            mode: LaunchMode.externalApplication,
                          );
                        },
                        child: Image.asset(
                          'assets/newAssets/insta.png',
                          height: 36.h,
                          width: 36.h,
                        ),
                      ),
                      // Gap(10.w),
                      // Image.asset(
                      //   'assets/newAssets/watsaap.png',
                      //   height: 36.h,
                      //   width: 36.h,
                      // ),
                    ],
                  ),

                  Gap(20.h),

                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.center,
                  //   children: [
                  //     InkWell(
                  //       onTap: () {
                  //         // Handle terms and conditions tap
                  //         launchUrl(
                  //           Uri.parse(StringConstant.termsAndConditionsUrl),
                  //           mode: LaunchMode.externalApplication,
                  //         );
                  //       },
                  //       child: Text(
                  //         'Terms & Conditions',
                  //         style: Theme.of(context).textTheme.bodyMedium
                  //             ?.copyWith(
                  //               color: AppColor.textColor,
                  //               fontWeight: FontWeight.w500,
                  //               fontSize: 16.sp,
                  //             ),
                  //       ),
                  //     ),
                  //     Gap(10.w),
                  //     InkWell(
                  //       onTap: () {
                  //         // Handle privacy policy tap
                  //         launchUrl(
                  //           Uri.parse(StringConstant.privacyPolicyUrl),
                  //           mode: LaunchMode.externalApplication,
                  //         );
                  //       },
                  //       child: Text(
                  //         'Privacy Policy',
                  //         style: Theme.of(context).textTheme.bodyMedium
                  //             ?.copyWith(
                  //               color: AppColor.textColor,
                  //               fontWeight: FontWeight.w500,
                  //               fontSize: 16.sp,
                  //             ),
                  //       ),
                  //     ),
                  //     Gap(10.w),
                  //     InkWell(
                  //       onTap: () {
                  //         // Handle about us tap
                  //         launchUrl(
                  //           Uri.parse(StringConstant.aboutUsUrl),
                  //           mode: LaunchMode.externalApplication,
                  //         );
                  //       },
                  //       child: Text(
                  //         'About Us',
                  //         style: Theme.of(context).textTheme.bodyMedium
                  //             ?.copyWith(
                  //               color: AppColor.textColor,
                  //               fontWeight: FontWeight.w500,
                  //               fontSize: 16.sp,
                  //             ),
                  //       ),
                  //     ),
                  //   ],
                  // ),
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
