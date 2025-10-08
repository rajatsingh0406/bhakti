// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'dart:io';
import 'package:bhakti_bhav/src/application/home/home_controller.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_app_header.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_cache_image.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wallpaper_manager_flutter/wallpaper_manager_flutter.dart';

class WallpaperDetailScreen extends StatefulWidget {
  const WallpaperDetailScreen({super.key, required this.wallpaperId});
  final String wallpaperId;

  @override
  State<WallpaperDetailScreen> createState() => _WallpaperDetailScreenState();
}

class _WallpaperDetailScreenState extends State<WallpaperDetailScreen> {
  bool isHomeLoading = false;
  bool isLockLoading = false;
  bool isBothLoading = false;

  final _wallpaperManager = WallpaperManagerFlutter();

  Future<File> _downloadToFileWithDio(
    String url, {
    void Function(int, int)? onProgress,
  }) async {
    final dio = Dio();
    final tempDir = await getTemporaryDirectory();
    final file = File(
      '${tempDir.path}/${DateTime.now().millisecondsSinceEpoch}.jpg',
    );

    // ensure parent exists
    await file.create(recursive: true);

    await dio.download(
      url,
      file.path,
      onReceiveProgress: onProgress,
      options: Options(responseType: ResponseType.bytes, followRedirects: true),
    );

    return file;
  }

  Future<void> _setWallpaperFromFile(
    BuildContext context,
    File file,
    int location,
  ) async {
    if (!Platform.isAndroid) {
      Get.snackbar(
        'Unsupported',
        'Wallpaper apply is supported on Android only.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    try {
      final success = await _wallpaperManager.setWallpaper(file, location);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            success ? 'Wallpaper set successfully!' : 'Failed to set wallpaper',
          ),
          backgroundColor: success ? Colors.green : Colors.red,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error setting wallpaper: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _applyWallpaper(String imageUrl, int location) async {
    setState(() {
      if (location == WallpaperManagerFlutter.homeScreen) isHomeLoading = true;
      if (location == WallpaperManagerFlutter.lockScreen) isLockLoading = true;
      if (location == WallpaperManagerFlutter.bothScreens) {
        isBothLoading = true;
      }
    });

    try {
      final file = await _downloadToFileWithDio(
        imageUrl,
        onProgress: (received, total) {
          if (kDebugMode) {
            debugPrint('Downloading wallpaper: $received / $total');
          }
        },
      );

      await _setWallpaperFromFile(context, file, location);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
      );
    } finally {
      if (!mounted) return;
      setState(() {
        isHomeLoading = false;
        isLockLoading = false;
        isBothLoading = false;
      });
    }
  }

  Future<Size> getImageSize(String url) async {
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

  // show dialog with Home / Lock / Both options
  void _showApplyDialog(BuildContext context, String imageUrl) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx) {
        int selected = 0; // 1 = home, 2 = lock, 3 = both
        return StatefulBuilder(
          builder: (context, setState) {
            Widget option(String label, int value) {
              final bool sel = selected == value;
              return Padding(
                padding: EdgeInsets.symmetric(vertical: 6.h),
                child: InkWell(
                  onTap: () => setState(() => selected = value),
                  borderRadius: BorderRadius.circular(8.r),
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    decoration: BoxDecoration(
                      color: sel
                          ? AppColor.mahroonColor.withOpacity(0.06)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(
                        color: sel
                            ? AppColor.mahroonColor
                            : AppColor.mahroonColor.withOpacity(0.25),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        label,
                        style: TextStyle(
                          color: sel
                              ? AppColor.mahroonColor
                              : AppColor.mahroonColor,
                          fontSize: 14.sp,
                          fontWeight: sel ? FontWeight.w600 : FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }

            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Padding(
                padding: EdgeInsets.all(16.r),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Choose a method',
                      style: TextStyle(
                        color: AppColor.mahroonColor,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    option('Home Screen', 1),
                    option('Lock Screen', 2),
                    option('Both', 3),
                    SizedBox(height: 14.h),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(color: AppColor.mahroonColor),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              padding: EdgeInsets.symmetric(vertical: 12.h),
                            ),
                            onPressed: () => Navigator.of(ctx).pop(),
                            child: Text(
                              'Cancel',
                              style: TextStyle(
                                color: AppColor.mahroonColor,
                                fontSize: 14.sp,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColor.mahroonColor,
                              padding: EdgeInsets.symmetric(vertical: 12.h),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                            ),
                            onPressed: selected == 0
                                ? null
                                : () {
                                    Navigator.of(ctx).pop();
                                    final int location = (selected == 1)
                                        ? WallpaperManagerFlutter.homeScreen
                                        : (selected == 2)
                                        ? WallpaperManagerFlutter.lockScreen
                                        : WallpaperManagerFlutter.bothScreens;
                                    _applyWallpaper(imageUrl, location);
                                  },
                            child: Text(
                              'Set',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14.sp,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
  @override
  Widget build(BuildContext context) {
    HomeController homeController = Get.find<HomeController>();
    Future<Size> getImageSize(String url) async {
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
                future: homeController.fetchSingleWallpaperData(widget.wallpaperId),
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
                                future: getImageSize(wallpaperModel.imageUrl!),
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
                                _showApplyDialog(
                                  context,
                                  wallpaperModel.imageUrl ?? '',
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
