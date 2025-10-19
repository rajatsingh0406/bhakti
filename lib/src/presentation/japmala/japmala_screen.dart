// ignore_for_file: deprecated_member_use

import 'package:bhakti_bhav/src/application/home/home_controller.dart';
import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/data/model/home/jaap_mala_model.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_app_header.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_image_text_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class JapmalaScreen extends StatelessWidget {
  const JapmalaScreen({super.key});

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
                CommonAppHeader(title: 'जाप माला (Jaap Maala)'),
                // Center(child: Text('Japmala Screen')),
                Gap(50.h),
                FutureBuilder<JapMalaModel>(
                  future: homeController.fetchJapMalaData(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return Center(child: Text('Error: ${snapshot.error}'));
                    } else if (!snapshot.hasData) {
                      return Center(child: Text('No JapMala data available'));
                    } else {
                      final japMalaList = snapshot.data?.data ?? [];

                      return Expanded(
                        child: ListView.separated(
                          itemCount: japMalaList.length,
                          itemBuilder: (context, index) {
                            final item = japMalaList[index];

                            debugPrint('this image uri 111---${item.imageUrl}');
                            return Stack(
                              children: [
                                CommonImageTextBox(
                                  imageUrl: item.imageUrl ?? '',
                                  hindiTitle: item.title?.hi ?? '',
                                  englishTitle: item.title?.en ?? '',
                                  onTap: item.accessType == 'paid'
                                      ? () {
                                          Get.toNamed(
                                            Routes.subscriptionScreen,
                                          );
                                        }
                                      : () {
                                          Get.toNamed(
                                            Routes.japmalaDetail,
                                            arguments: {'page': item},
                                          );
                                        },
                                  isPaid: item.accessType,
                                ),
                              ],
                            );
                          },
                          separatorBuilder: (context, index) => Gap(10.h),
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
