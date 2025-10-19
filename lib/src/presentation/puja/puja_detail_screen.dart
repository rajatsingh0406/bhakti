import 'package:bhakti_bhav/src/application/home/home_controller.dart';
import 'package:bhakti_bhav/src/data/model/puja/single_puja_model.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_app_header.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_box_appbar.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_cache_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class PujaDetailScreen extends StatelessWidget {
  const PujaDetailScreen({
    super.key,
    required this.pujaId,
    required this.pujaHindi,
    required this.pujaEnglish,
  });
  final String pujaId;
  final String pujaHindi;
  final String pujaEnglish;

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
            padding: EdgeInsets.symmetric(horizontal: 16.sp, vertical: 10.sp),
            child: Column(
              children: [
                // CommonAppHeader(title: 'पूजा (Puja)'),
                CustomBoxAppHeader(
                  titleHindi: pujaHindi,
                  titleEnglish: pujaEnglish,
                  subtitle: 'पूजा करे (Puja Kare)',
                ),
                // Add your widgets here
                FutureBuilder<SinglePujaModel?>(
                  future: homeController.fetchSinglePujaData(pujaId),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return Center(child: Text('Error: ${snapshot.error}'));
                    } else if (!snapshot.hasData) {
                      return Center(child: Text('No Puja data available'));
                    } else {
                      final pujaData = snapshot.data;

                      return Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              Gap(20.h),
                              AspectRatio(
                                aspectRatio: 2 / 3,
                                child: CustomCacheImage(
                                  imageUrl: pujaData?.doc?.imageUrl ?? '',
                                  color: AppColor.transparentColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
