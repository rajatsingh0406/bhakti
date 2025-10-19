// ignore_for_file: deprecated_member_use

import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/data/model/katha/katha_category_model.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/card_blur_widget.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_box_appbar.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_image_text_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class KathaCategoryDetailScreen extends StatelessWidget {
  const KathaCategoryDetailScreen({super.key, required this.kathaModel, required this.titleEnglish, required this.titleHindi});
  final List<Katha> kathaModel;
  final String titleEnglish;
  final String titleHindi;

  @override
  Widget build(BuildContext context) {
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
            child: SingleChildScrollView(
              child: Column(
                children: [
                   CustomBoxAppHeader(
                  titleHindi: titleHindi,
                  titleEnglish: titleEnglish,
                  subtitle: 'व्रत कथा (Vrat Katha)',
                ),
                  // Add your widgets here
                  Gap(30.h),

                  ListView.separated(
                    itemCount: kathaModel.length,
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      final vrat = kathaModel[index];

                      debugPrint(
                        'Katha model length: ${vrat.accessType} ---- ${vrat.id}',
                      );
                      final isPaidItem = vrat.accessType == 'paid';

                      return Stack(
                        children: [
                          CommonImageTextBox(
                            onTap: () {
                              if (isPaidItem) {
                               
                                Get.toNamed(Routes.subscriptionScreen);
                                return;
                              }

                              Get.toNamed(
                                Routes.vratDetail,
                                arguments: {'page': vrat.id},
                              );
                            },
                            imageUrl: vrat.imagethumb ?? '',
                            hindiTitle: vrat.name?.hi ?? '',
                            englishTitle: vrat.name?.en ?? '',
                          ),
                          // Blur overlay for paid items
                          if (isPaidItem) CardBlurWidget(),
                        ],
                      );
                    },
                    separatorBuilder: (context, index) => Gap(10.h),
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
