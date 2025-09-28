import 'package:bhakti_bhav/src/data/model/home/jaap_mala_model.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_app_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class JapmalaDetailScreen extends StatelessWidget {
  const JapmalaDetailScreen({super.key, required this.japMala});
  final JapMala japMala;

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
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                JapMalaAppHeader(title: japMala.description.hi),
                Gap(40.h),
                Expanded(
                  child: PageView.builder(
                    itemCount: japMala.names.length,
                    itemBuilder: (context, index) {
                      final name = japMala.names[index];
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              Image.asset(
                                'assets/newAssets/jaapMala_leaf.png',
                                height: 250.h,
                                // width: 450.w,
                                // fit: BoxFit.fitWidth,
                              ),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'ॐ श्री',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          color: AppColor.mahroonColor,
                                          fontSize: 20.sp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                  Text(
                                    name.nameHi,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          color: AppColor.mahroonColor,
                                          fontSize: 22.sp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                    textAlign: TextAlign.center,
                                  ),
                                  Text(
                                    'नमो नमः',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          color: AppColor.mahroonColor,
                                          fontSize: 18.sp,
                                        ),
                                  ),
                                  // SizedBox(height: 8.h),
                                  // Text(
                                  //   '(Om Shree ${name.nameEn} Namo Namah)',
                                  //   style: Theme.of(context)
                                  //       .textTheme
                                  //       .bodyMedium
                                  //       ?.copyWith(
                                  //         color: AppColor.mahroonColor,
                                  //         fontSize: 14.sp,
                                  //       ),
                                  //   textAlign: TextAlign.center,
                                  // ),
                                ],
                              ),
                            ],
                          ),
                          Gap(30.h),
                          Text(
                            'अर्थ:',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                                  color: AppColor.mahroonColor,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          Gap(8.h),
                          Text(
                            name.meaningHi,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                                  color: AppColor.mahroonColor,
                                  fontSize: 16.sp,
                                ),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            name.meaningEn,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: AppColor.mahroonColor,
                                  fontSize: 14.sp,
                                ),
                            textAlign: TextAlign.center,
                          ),
                        ],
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
