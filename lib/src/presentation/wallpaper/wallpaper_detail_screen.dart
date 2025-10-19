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
import 'package:permission_handler/permission_handler.dart';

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
  bool isDownloading = false; // ✅ Add download loading state

  final _wallpaperManager = WallpaperManagerFlutter();

  // ✅ Updated download method
  Future<void> _downloadWallpaper(String imageUrl) async {
    setState(() {
      isDownloading = true;
    });

    try {
      debugPrint('Starting download process...');

      // Request storage permission (remove the initial snackbar)
      final hasPermission = await _requestStoragePermission();

      if (!hasPermission) {
        if (!mounted) return;
        Get.snackbar(
          'Permission Denied',
          'Storage permission is required to download wallpapers',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
          duration: Duration(seconds: 3),
        );
        return;
      }

      debugPrint('Permission granted, starting download...');

      // Show progress dialog
      Get.dialog(
        WillPopScope(
          onWillPop: () async => false,
          child: Dialog(
            backgroundColor: Colors.transparent,
            child: Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(color: AppColor.mahroonColor),
                  Gap(16.h),
                  Text(
                    'Downloading wallpaper...',
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: AppColor.textColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        barrierDismissible: false,
      );

      // Download the image
      final file = await _downloadImageToGallery(imageUrl);

      // Close progress dialog
      if (Get.isDialogOpen ?? false) {
        Get.back();
      }

      if (file != null) {
        debugPrint('Download successful: ${file.path}');

        if (!mounted) return;
        Get.snackbar(
          'Success',
          'Wallpaper downloaded successfully!\nSaved to: Downloads/BhaktiBhav',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: Duration(seconds: 3),
        );
      } else {
        if (!mounted) return;
        Get.snackbar(
          'Error',
          'Failed to download wallpaper',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      // Close progress dialog if open
      if (Get.isDialogOpen ?? false) {
        Get.back();
      }

      debugPrint('Download error: $e');
      if (!mounted) return;
      Get.snackbar(
        'Error',
        'Download failed: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      if (mounted) {
        setState(() {
          isDownloading = false;
        });
      }
    }
  }

  // ✅ Enhanced permission request method
  Future<bool> _requestStoragePermission() async {
    if (Platform.isAndroid) {
      try {
        // Check current permission status first
        PermissionStatus storageStatus = await Permission.storage.status;
        PermissionStatus photosStatus = await Permission.photos.status;

        debugPrint('Current storage permission status: $storageStatus');
        debugPrint('Current photos permission status: $photosStatus');

        // If already granted, return true
        if (storageStatus.isGranted || photosStatus.isGranted) {
          debugPrint('Permission already granted');
          return true;
        }

        // Add a small delay to ensure UI is ready
        await Future.delayed(Duration(milliseconds: 500));

        // Request multiple permissions at once
        Map<Permission, PermissionStatus> statuses = await [
          Permission.storage,
          Permission.photos,
        ].request();

        debugPrint('Permission request results:');
        statuses.forEach((permission, status) {
          debugPrint('$permission: $status');
        });

        // Check if any permission is granted
        bool hasPermission = statuses.values.any((status) => status.isGranted);

        if (hasPermission) {
          debugPrint('Permission granted after request');
          return true;
        }

        // Check if permanently denied
        bool isPermanentlyDenied = statuses.values.any(
          (status) => status.isPermanentlyDenied,
        );

        if (isPermanentlyDenied) {
          debugPrint('Permission permanently denied, showing settings dialog');
          _showPermissionDialog();
          return false;
        }

        // If denied but not permanently, show explanation
        if (statuses.values.any((status) => status.isDenied)) {
          debugPrint('Permission denied, showing explanation');
          _showPermissionExplanationDialog();
          return false;
        }

        return false;
      } catch (e) {
        debugPrint('Error requesting permission: $e');
        return false;
      }
    } else if (Platform.isIOS) {
      PermissionStatus result = await Permission.photos.request();
      debugPrint('iOS photos permission result: $result');
      return result.isGranted;
    }

    return true; // For other platforms
  }

  // ✅ Show dialog to open app settings
  void _showPermissionDialog() {
    Get.dialog(
      AlertDialog(
        title: Text('Permission Required'),
        content: Text(
          'Storage permission is required to download wallpapers. Please grant permission from app settings.',
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: Text('Cancel')),
          TextButton(
            onPressed: () {
              Get.back();
              openAppSettings(); // This opens app settings
            },
            child: Text('Settings'),
          ),
        ],
      ),
    );
  }

  // ✅ Show explanation dialog for permission
  void _showPermissionExplanationDialog() {
    Get.dialog(
      AlertDialog(
        title: Text('Storage Permission Required'),
        content: Text(
          'This app needs storage permission to download wallpapers to your device. Please grant the permission to continue.',
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: Text('Cancel')),
          TextButton(
            onPressed: () async {
              Get.back();
              // Try requesting permission again
              await Future.delayed(Duration(milliseconds: 300));
              _requestPermissionAgain();
            },
            child: Text('Try Again'),
          ),
        ],
      ),
    );
  }

  // ✅ Try requesting permission again
  Future<void> _requestPermissionAgain() async {
    try {
      PermissionStatus storageResult = await Permission.storage.request();
      debugPrint('Second storage permission request: $storageResult');

      if (!storageResult.isGranted) {
        PermissionStatus photosResult = await Permission.photos.request();
        debugPrint('Second photos permission request: $photosResult');

        if (!photosResult.isGranted) {
          Get.snackbar(
            'Permission Required',
            'Storage permission is needed to download wallpapers',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.orange,
            colorText: Colors.white,
          );
        }
      }
    } catch (e) {
      debugPrint('Error in second permission request: $e');
    }
  }

  // ✅ Download image to local storage
  Future<File?> _downloadImageToGallery(String url) async {
    try {
      final dio = Dio();

      // Get downloads directory
      Directory? directory;
      if (Platform.isAndroid) {
        directory = Directory('/storage/emulated/0/Download/BhaktiBhav');
      } else {
        directory = await getApplicationDocumentsDirectory();
      }

      // Create directory if it doesn't exist
      if (!await directory.exists()) {
        await directory.create(recursive: true);
      }

      // Generate unique filename
      final fileName = 'wallpaper_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final file = File('${directory.path}/$fileName');

      // Download with progress
      await dio.download(
        url,
        file.path,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            final progress = (received / total * 100).toStringAsFixed(0);
            debugPrint('Download progress: $progress%');
          }
        },
        options: Options(
          responseType: ResponseType.bytes,
          followRedirects: true,
          headers: {
            'User-Agent':
                'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
          },
        ),
      );

      return file;
    } catch (e) {
      debugPrint('Error downloading image: $e');
      return null;
    }
  }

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
                future: homeController.fetchSingleWallpaperData(
                  widget.wallpaperId,
                ),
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
                                _downloadWallpaper(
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
                        Gap(20.h),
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

  // ✅ Helper method to build action buttons
  Widget _buildActionButton({
    required BuildContext context,
    required String label,
    required VoidCallback onTap,
    required bool isLoading,
  }) {
    return InkWell(
      onTap: isLoading ? null : onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15.sp, vertical: 8.sp),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: isLoading
                ? AppColor.mahroonColor.withOpacity(0.5)
                : AppColor.mahroonColor,
          ),
          color: isLoading ? Colors.grey.withOpacity(0.1) : Colors.transparent,
        ),
        child: isLoading
            ? SizedBox(
                width: 20.w,
                height: 20.h,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColor.mahroonColor,
                ),
              )
            : Text(
                label,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isLoading
                      ? AppColor.mahroonColor.withOpacity(0.5)
                      : AppColor.mahroonColor,
                  fontSize: 16.sp,
                ),
              ),
      ),
    );
  }
}
