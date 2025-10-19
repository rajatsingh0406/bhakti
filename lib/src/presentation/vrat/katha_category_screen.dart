// ignore_for_file: deprecated_member_use
import 'package:bhakti_bhav/src/application/auth/auth_controller.dart';
import 'package:bhakti_bhav/src/application/home/home_controller.dart';
import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/data/model/katha/katha_category_model.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/card_blur_widget.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_app_header.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_cache_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class KathaCategoryScreen extends StatelessWidget {
  const KathaCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController homeController = Get.find<HomeController>();
    final AuthController authController = Get.find<AuthController>();
    debugPrint('User logged in: ${authController.isUserLoggedIn.value}');
    return Scaffold(
      // appBar: AppBar(title: Text(AppLocalizations.of(context)!.vrat)),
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
                CommonAppHeader(title: 'व्रत कथा (Vrat Katha)'),
                Expanded(
                  child: FutureBuilder<KathaCategoryModel?>(
                    future: homeController.fetchKathaCategoryData(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      } else if (!snapshot.hasData) {
                        return Center(child: Text('No Vrat data available'));
                      } else {
                        final categories =
                            snapshot.data?.categories ?? <dynamic>[];
                        final uncategorized =
                            snapshot.data?.uncategorizedKathas ?? <dynamic>[];

                        // Combine and transform the data similar to JavaScript
                        final combined = [
                          ...categories.map(
                            (item) => {'data': item, 'isCategory': true},
                          ),
                          ...uncategorized.map(
                            (item) => {'data': item, 'isCategory': false},
                          ),
                        ];

                        // Set accessType for categories (similar to JS logic)
                        for (var item in combined) {
                          if (item['isCategory'] == true) {
                            final category = item['data'] as Category;
                            if (category.kathas != null &&
                                category.kathas!.isNotEmpty) {
                              final allKathasPaid = category.kathas!.every(
                                (katha) => katha.accessType == 'paid',
                              );
                              item['accessType'] = allKathasPaid
                                  ? 'paid'
                                  : 'free';
                            } else {
                              item['accessType'] = 'free';
                            }
                          } else {
                            final katha = item['data'] as Katha;
                            item['accessType'] = katha.accessType ?? 'free';
                          }
                        }

                        // Sort by access type (free items first, paid items last)
                        combined.sort((a, b) {
                          final aAccessType = a['accessType'] as String;
                          final bAccessType = b['accessType'] as String;

                          if (aAccessType == 'free' && bAccessType == 'paid') {
                            return -1; // a comes before b
                          } else if (aAccessType == 'paid' &&
                              bAccessType == 'free') {
                            return 1; // b comes before a
                          } else {
                            return 0; // maintain original order
                          }
                        });

                        return Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.sp,
                            vertical: 30.sp,
                          ),
                          child: GridView.builder(
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  mainAxisExtent: 200.h,
                                  crossAxisSpacing: 20.sp,
                                  mainAxisSpacing: 20.sp,
                                ),
                            itemCount: combined.length,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              final itemWrapper = combined[index];
                              final vrat = itemWrapper['data'];
                              final isCategory =
                                  itemWrapper['isCategory'] as bool;
                              final accessType =
                                  itemWrapper['accessType'] as String;

                              if (isCategory) {
                                final cat = vrat as Category;
                                debugPrint(
                                  'Rendering item at index $index: isCategory = $isCategory ----- Category ---- ${cat.id} ---- AccessType: $accessType',
                                );
                              } else {
                                final katha = vrat as Katha;
                                debugPrint(
                                  'Rendering item at index $index: isCategory = $isCategory ----- ${katha.accessType} ---- ${katha.id}',
                                );
                              }

                              return InkWell(
                                onTap: () {
                                  // Check if item is paid and should be restricted
                                  final isPaidItem = accessType == 'paid';
                                  if (isPaidItem) {
                               
                                Get.toNamed(Routes.subscriptionScreen);
                                return;
                              }

                                  // if (isPaidItem) {
                                  //   // if (authController.isUserLoggedIn.value ==
                                  //   //     false) {
                                  //   //   Get.defaultDialog(
                                  //   //     title: 'Login Required',
                                  //   //     middleText:
                                  //   //         'Please log in to access paid content.',
                                  //   //     textCancel: 'Cancel',
                                  //   //     textConfirm: 'Login',
                                  //   //     onConfirm: () {
                                  //   //       Get.back();
                                  //   //       Get.toNamed(Routes.login);
                                  //   //     },
                                  //   //   );
                                  //   //   return;
                                  //   // }

                                  //   // Get.defaultDialog(
                                  //   //   title: 'Subscription Required',
                                  //   //   middleText:
                                  //   //       'This is a paid item. Please subscribe to access.',
                                  //   //   textCancel: 'Cancel',
                                  //   //   textConfirm: 'Subscribe',
                                  //   //   onConfirm: () {
                                  //   //     Get.back();
                                  //   //     Get.toNamed(Routes.subscriptionScreen);
                                  //   //   },
                                  //   // );
                                  //   Get.toNamed(Routes.subscriptionScreen);
                                  //   return;
                                  // }

                                  if (isCategory) {
                                    final cat = vrat as Category;
                                    if (cat.kathas != null &&
                                        cat.kathas!.isNotEmpty) {
                                      debugPrint(
                                        'Navigating to category with id: ${cat.kathas!.length}',
                                      );
                                      Get.toNamed(
                                        Routes.kathaCategoryDetail,
                                        arguments: {
                                          'page': cat.kathas,
                                          'titleHindi': cat.name?.hi ?? '',
                                          'titleEnglish': cat.name?.en ?? '',
                                        },
                                      );
                                    } else {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'No kathas available for ${cat.name?.en ?? 'this category'}',
                                          ),
                                        ),
                                      );
                                    }
                                  } else {
                                    final katha = vrat as Katha;
                                    debugPrint(
                                      'Tapped on katha ${katha.name?.en} ---- ${katha.id}',
                                    );
                                    Get.toNamed(
                                      Routes.vratDetail,
                                      arguments: {'page': katha.id},
                                    );
                                  }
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
                                          vrat?.imageUrl != null &&
                                                  vrat?.imageUrl?.isNotEmpty ==
                                                      true
                                              ? Padding(
                                                  padding: EdgeInsets.symmetric(
                                                    horizontal: 10.sp,
                                                  ),
                                                  child: AspectRatio(
                                                    aspectRatio: 1.sp,
                                                    child: CustomCacheImage(
                                                      color: AppColor
                                                          .transparentColor,
                                                      borderRadius:
                                                          BorderRadius.zero,
                                                      imageUrl:
                                                          vrat?.imagethumb ??
                                                          '',
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                )
                                              : Padding(
                                                  padding: EdgeInsets.symmetric(
                                                    horizontal: 10.sp,
                                                  ),
                                                  child: AspectRatio(
                                                    aspectRatio: 1.sp,
                                                    child: CustomCacheImage(
                                                      color: AppColor
                                                          .transparentColor,
                                                      borderRadius:
                                                          BorderRadius.zero,
                                                      imageUrl: '',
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
                                                vrat?.name?.hi ?? '',
                                                style: TextStyle(
                                                  fontSize: 14.sp,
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
                                                vrat?.name?.en ?? '',
                                                maxLines: 1,
                                                textScaleFactor: 1.sp,
                                                overflow: TextOverflow.ellipsis,
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  fontSize: 12.sp,
                                                  color: AppColor.textColor,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Blur overlay for paid items
                                    if (accessType == 'paid') CardBlurWidget(),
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
