// ignore_for_file: deprecated_member_use

import 'dart:async';

import 'package:bhakti_bhav/src/data/model/home/wallpaper_model.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_app_header.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_cache_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class WallpaperDetailScreen extends StatelessWidget {
  const WallpaperDetailScreen({super.key, required this.wallpaperModel});
  final WallpaperModel wallpaperModel;

  @override
  Widget build(BuildContext context) {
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
            image: AssetImage('aassets/newAssets/repeat_bg.png'),
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: SingleChildScrollView(
              child: Column(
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
                              final aspectRatio = size.width / size.height;
                              return Center(
                                child: AspectRatio(
                                  aspectRatio: aspectRatio,
                                  child: CustomCacheImage(
                                    imageUrl: wallpaperModel.imageUrl ?? '',
                                    fit: BoxFit.contain, // avoid stretching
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
                      ElevatedButton.icon(
                        onPressed: () {
                          final uri = Uri.parse(wallpaperModel.imageUrl ?? '');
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
                        style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all(
                            AppColor.mahroonColor,
                          ),
                          foregroundColor: MaterialStateProperty.all(
                            AppColor.white,
                          ),
                        ),
                        icon: const Icon(Icons.download),
                        label: const Text('Download'),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          // Handle set as wallpaper action
                          debugPrint(
                            'Set as wallpaper ${wallpaperModel.id ?? ''}',
                          );
                          Share.shareUri(
                            Uri.parse(wallpaperModel.imageUrl ?? ''),
                          );
                        },
                        style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all(
                            AppColor.mahroonColor,
                          ),
                          foregroundColor: MaterialStateProperty.all(
                            AppColor.white,
                          ),
                        ),
                        icon: const Icon(Icons.share),
                        label: const Text('Share'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
