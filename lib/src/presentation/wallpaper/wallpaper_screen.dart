// ignore_for_file: deprecated_member_use

import 'package:bhakti_bhav/src/application/home/home_controller.dart';
import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/card_blur_widget.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_app_header.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_cache_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class WallpaperScreen extends StatefulWidget {
  const WallpaperScreen({super.key});

  @override
  State<WallpaperScreen> createState() => _WallpaperScreenState();
}

class _WallpaperScreenState extends State<WallpaperScreen> {
  // final List<String> categories = const [
  //   'All',
  //   'Shiva',
  //   'Lakshmi',
  //   'Hanuman',
  //   'Ganesh',
  // ];
  String selectedCategory = 'All';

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
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Column(
              children: [
                CommonAppHeader(title: 'वॉलपेपर (Wallpapers)'),
                SizedBox(height: 10.h),
                // Filter bar
                SizedBox(
                  height: 36.h,
                  child: FutureBuilder(
                    future: homeController.fetchWallpaperCategoryData(),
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
                      final categoriesData = asyncSnapshot.data?.data ?? [];
                      final categories =
                          ['All'] +
                          (categoriesData
                              .map((e) => e.name?.en ?? '')
                              .toList());
                      return ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: categories.length,
                        separatorBuilder: (_, __) => SizedBox(width: 8.w),
                        itemBuilder: (context, index) {
                          final cat = categories[index];
                          final isSelected = cat == selectedCategory;
                          return GestureDetector(
                            onTap: () {
                              debugPrint(
                                'Selected category: $cat ---- --- $selectedCategory',
                              );
                              setState(() {
                                selectedCategory = cat;
                              });

                              debugPrint(
                                'Selected category: $selectedCategory ----- $cat',
                              );
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 18.w,
                                vertical: 8.h,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected ? Colors.brown : Colors.white,
                                borderRadius: BorderRadius.circular(18.r),
                                border: Border.all(color: Colors.brown),
                              ),
                              child: Text(
                                cat,
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.brown,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
                SizedBox(height: 10.h),
                Expanded(
                  child: FutureBuilder(
                    future:
                        // homeController.fetchWallpaperData(),
                        selectedCategory == 'All'
                        ? homeController.fetchWallpaperData()
                        : selectedCategory == 'Shiv Ji'
                        ? homeController.fetchWallpaperDataByName('shiva')
                        : selectedCategory == 'Lakshmi'
                        ? homeController.fetchWallpaperDataByName('lakshmi')
                        : selectedCategory == 'Hanuman'
                        ? homeController.fetchWallpaperDataByName('hanuman')
                        : selectedCategory == 'Ganesh Ji 101'
                        ? homeController.fetchWallpaperDataByName('ganesh')
                        : homeController.fetchWallpaperData(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(child: CircularProgressIndicator());
                      }
                      if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      }
                      final featureCategories = snapshot.data?.data ?? [];
                      return GridView.builder(
                        itemCount: featureCategories.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 12.h,
                          crossAxisSpacing: 12.w,
                          childAspectRatio: 0.8,
                        ),
                        itemBuilder: (context, index) {
                          final item = featureCategories[index];
                          return Stack(
                            children: [
                              InkWell(
                                onTap: () {
                                  if (item.imageUrl == null) return;
                                  if (item.accessType != 'free') {
                                    Get.toNamed(Routes.subscriptionScreen);
                                    return;
                                  }
                                  // Handle image tap
                                  debugPrint('Tapped on wallpaper ${item.id}');
                                  Get.toNamed(
                                    Routes.wallpaperDetail,
                                    arguments: {'wallpaperId': item.id},
                                  );
                                },
                                child: CustomCacheImage(
                                  imageUrl: item.imageUrl ?? '',
                                  borderRadius: BorderRadius.circular(15.r),
                                ),
                              ),
                              Positioned(
                                bottom: 8.h,
                                left: 8.w,
                                right: 8.w,
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 8.w,
                                    vertical: 4.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withOpacity(0.7),
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          // Handle like action
                                          debugPrint(
                                            'Liked wallpaper ${item.id}',
                                          );
                                        },
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.favorite,
                                              color: Colors.white,
                                              size: 16.sp,
                                            ),
                                            SizedBox(width: 4.w),
                                            Text(
                                              '${item.likes}',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 12.sp,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      InkWell(
                                        onTap: () {
                                          // Handle download action
                                          debugPrint(
                                            'Downloaded wallpaper ${item.id ?? ''}',
                                          );
                                          final uri = Uri.parse(
                                            item.imageUrl ?? '',
                                          );
                                          try {
                                            launchUrl(uri);
                                          } catch (e) {
                                            throw 'There was an error trying to launch the URL: $uri';
                                          }
                                        },
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.download,
                                              color: Colors.white,
                                              size: 16.sp,
                                            ),
                                            SizedBox(width: 4.w),
                                            Text(
                                              '${item.downloads}K',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 12.sp,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              if (item.accessType != 'free') CardBlurWidget(),
                            ],
                          );
                        },
                      );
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
