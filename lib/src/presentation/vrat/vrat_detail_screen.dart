import 'package:bhakti_bhav/src/data/model/home/vrat_model.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_app_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class VratDetailScreen extends StatelessWidget {
  const VratDetailScreen({super.key, required this.vrat});
  final VratModel vrat;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: const Text('Vrat Detail')),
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
            padding: EdgeInsets.symmetric(horizontal: 16.sp, vertical: 10.h),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonAppHeader(
                    title: vrat.title?[Get.locale?.languageCode] ?? '',
                  ),
                  Center(
                    child: Text(
                      vrat.title?[Get.locale?.languageCode] ?? '',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 22.sp,
                        color: AppColor.mahroonColor,
                      ),
                    ),
                  ),
                  Gap(10.h),
                  Center(
                    child: Text(
                      vrat.description?[Get.locale?.languageCode] ?? '',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 18.sp,
                        color: AppColor.mahroonColor,
                      ),
                    ),
                  ),
                  Gap(10.h),
                  Html(
                    data: vrat.story?[Get.locale?.languageCode] ?? '',
                    style: {
                      "body": Style(
                        color: AppColor.mahroonColor,
                        fontSize: FontSize(16.sp),
                      ),
                    },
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
