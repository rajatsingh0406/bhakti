// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'package:bhakti_bhav/src/application/home/home_controller.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_app_header.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_cache_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class WallpaperDetailScreen extends StatelessWidget {
  const WallpaperDetailScreen({super.key, required this.wallpaperId});
  final String wallpaperId;

  @override
  Widget build(BuildContext context) {
    HomeController homeController = Get.find<HomeController>();
    Future<Size> _getImageSize(String url) async {
      final Completer<Size> completer = Completer();
      final Image image = Image.network(url);
      image.image
          .resolve(const ImageConfiguration())
          .addListener(
            ImageStreamListener((ImageInfo info, bool _) {
              final myImage = info.image;
              completer.complete(
                Size(myImage.width.toDouble(), myImage.height.toDouble()),
              );
            }),
          );
      return completer.future;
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
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: SingleChildScrollView(
              child: FutureBuilder(
                future: homeController.fetchSingleWallpaperData(wallpaperId),
                builder: (context, asyncSnapshot) {
                  if (asyncSnapshot.connectionState ==
                      ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (asyncSnapshot.hasError) {
                    return Center(child: Text('Error: ${asyncSnapshot.error}'));
                  } else if (!asyncSnapshot.hasData) {
                    return const Center(
                      child: Text('No Wallpaper data available'),
                    );
                  } else {
                    final wallpaperModel = asyncSnapshot.data?.data;
                    debugPrint('this image uri---${wallpaperModel?.imageUrl}');
                    if (wallpaperModel == null) {
                      return const Center(
                        child: Text('No Wallpaper data available'),
                      );
                    }
                    return Column(
                      children: [
                        CustomAppHeader(title: 'Wallpaper Detail'),
                        // Center(child: Text('Wallpaper Detail Screen')),
                        Gap(30.h),
                        wallpaperModel.imageUrl != null &&
                                wallpaperModel.imageUrl!.isNotEmpty
                            ? FutureBuilder<Size>(
                                future: _getImageSize(wallpaperModel.imageUrl!),
                                builder: (context, snapshot) {
                                  if (snapshot.connectionState ==
                                      ConnectionState.waiting) {
                                    return const Center(
                                      child: CircularProgressIndicator(
                                        color: AppColor.mahroonColor,
                                      ),
                                    );
                                  }
                                  if (snapshot.connectionState ==
                                          ConnectionState.done &&
                                      snapshot.hasData) {
                                    final size = snapshot.data!;
                                    final aspectRatio =
                                        size.width / size.height;
                                    // final aspectRatio = 740 / 740;
                                    return Center(
                                      child: AspectRatio(
                                        aspectRatio: aspectRatio,
                                        child: CustomCacheImage(
                                          imageUrl:
                                              wallpaperModel.imageUrl ?? '',
                                        ),
                                      ),
                                    );
                                  } else {
                                    return const Center(
                                      child: CircularProgressIndicator(),
                                    );
                                  }
                                },
                              )
                            : const Center(child: Text('No image available')),

                        Gap(40.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            InkWell(
                              onTap: () {
                                // Handle apply action
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 15.sp,
                                  vertical: 8.sp,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10.r),
                                  border: Border.all(
                                    color: AppColor.mahroonColor,
                                  ),
                                ),
                                child: Text(
                                  'Apply',
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(
                                        color: AppColor.mahroonColor,

                                        fontSize: 16.sp,
                                      ),
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                // Handle apply action
                                final uri = Uri.parse(
                                  wallpaperModel.imageUrl ?? '',
                                );
                                try {
                                  launchUrl(uri);
                                } catch (e) {
                                  throw 'There was an error trying to launch the URL: $uri';
                                }
                                // Handle download action
                                debugPrint(
                                  'Downloaded wallpaper ${wallpaperModel.id ?? ''}',
                                );
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 15.sp,
                                  vertical: 8.sp,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10.r),
                                  border: Border.all(
                                    color: AppColor.mahroonColor,
                                  ),
                                ),
                                child: Text(
                                  'Download',
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(
                                        color: AppColor.mahroonColor,

                                        fontSize: 16.sp,
                                      ),
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                // Handle apply action
                                Share.shareUri(
                                  Uri.parse(wallpaperModel.imageUrl ?? ''),
                                );
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 15.sp,
                                  vertical: 8.sp,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10.r),
                                  border: Border.all(
                                    color: AppColor.mahroonColor,
                                  ),
                                ),
                                child: Text(
                                  'Share',
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(
                                        color: AppColor.mahroonColor,

                                        fontSize: 16.sp,
                                      ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    );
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
