// ignore_for_file: deprecated_member_use

import 'package:bhakti_bhav/src/application/home/home_controller.dart';
import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_app_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  String _selectedPlan = 'Platinum';

  Widget _planCard({
    required String id,
    required String titleHi,
    required String titleEn,
    required String price,
    required bool highlighted,
  }) {
    final isSelected = _selectedPlan == id;
    return GestureDetector(
      onTap: () => setState(() => _selectedPlan = id),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(12.sp),
        decoration: BoxDecoration(
          color: AppColor.lightOrange.withOpacity(0.6),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected
                ? AppColor.mahroonColor
                : AppColor.mahroonColor.withOpacity(0.3),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColor.black.withOpacity(0.06),
              blurRadius: 8.r,
              offset: Offset(0, 4.h),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              titleHi,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColor.textColor,
                fontWeight: FontWeight.w600,
                fontSize: 18.sp,
              ),
            ),
            Text(
              titleEn,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColor.textColor.withOpacity(0.7),
                fontSize: 12.sp,
              ),
            ),
            Gap(10.sp),
            Text(
              '₹ $price',
              style: TextStyle(
                color: AppColor.mahroonColor,
                fontWeight: FontWeight.w700,
                fontSize: 16.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final HomeController homeController = Get.find<HomeController>();
    return Scaffold(
      // background already done by user; keep same decoration
      body: DecoratedBox(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/newAssets/background.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 24.sp,
                  vertical: 12.sp,
                ),
                child: CommonAppHeader(
                  title: 'सब्सक्रिप्शन (Subscription)',
                  calledFrom: 'home',
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: 24.sp,
                    vertical: 12.sp,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Banner / Illustration
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          // Replace with your asset if available
                          Image.asset(
                            'assets/newAssets/subscription_card.png',
                            // height: 90.h,
                            fit: BoxFit.contain,
                          ),
                          // SizedBox(height: 8.h),
                          Text(
                            'Happy Navratri',
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(
                                  color: AppColor.textColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20.sp,
                                ),
                          ),
                        ],
                      ),
                      Gap(20.h),
                      Text(
                        'हो जाए प्रभु की भक्ति में लीन।',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColor.textColor,
                          // fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                        ),
                      ),
                      Text(
                        'Ho jaye prabhu ki bhakti mai lein',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColor.textColor,
                          // fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                        ),
                      ),
                      Gap(20.h),

                      // Plans
                      _planCard(
                        id: 'Platinum',
                        titleHi: 'प्लैटिनम/Platinum',
                        titleEn: '365 Days',
                        price: '299',
                        highlighted: true,
                      ),
                      Gap(10.h),
                      _planCard(
                        id: 'Silver',
                        titleHi: 'सिल्वर/Silver',
                        titleEn: '90 Days',
                        price: '99',
                        highlighted: false,
                      ),

                      Gap(50.h),

                      // CTA
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColor.mahroonColor,
                                padding: EdgeInsets.symmetric(vertical: 14.h),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                              ),
                              onPressed: () {
                                homeController.setSubscribed(true);
                                homeController.setLoggedIn(true);
                                Get.toNamed(Routes.home);
                              },
                              child: Text(
                                'Get Started',
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Gap(20.h),
                      InkWell(
                        onTap: () => Get.toNamed(Routes.home),
                        child: Container(
                          height: 35.h,
                          width: 90.w,
                          decoration: BoxDecoration(
                            color: AppColor.white.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(10.r),
                            border: Border.all(
                              color: AppColor.mahroonColor,
                              width: 0.5,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              'Skip',
                              style: TextStyle(color: AppColor.mahroonColor),
                            ),
                          ),
                        ),
                      ),
                      Gap(20.h),
                      Divider(color: AppColor.mahroonColor),
                      Gap(20.h),
                      Text(
                        'आपको क्या प्राप्त होगा?',
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(
                              color: AppColor.textColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 20.sp,
                            ),
                      ),
                      Text(
                        'What will you get?',
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(
                              color: AppColor.textColor,
                              fontWeight: FontWeight.w700,
                              fontSize: 22.sp,
                            ),
                      ),
                      Gap(20.h),

                      _benefitBoxes([
                        'आपके व्रत अनुष्ठान के लिए संपूर्ण व्रत कथा\nComplete Vrat Katha for your rituals',
                        'पूजन के लिए पवित्र जाप माला एवं शक्तिशाली मंत्र\nSacred Jaap Maala & Powerful Mantras',
                        'दैनिक भक्ति हेतु आरती एवं चालीसा\nAarti & Chalisa for daily devotion',
                        'आध्यात्मिक प्रेरणा देने वाले भक्ति भाव से भरपूर वॉलपेपर\nSpiritual Wallpaper for divine inspiration',
                        'शांति एवं सकारात्मकता के लिए दैनिक मंत्र\nDaily Mantra for peace and positivity',
                        'शुभ मुहूर्त सहित दैनिक पंचांग\nDaily Panchang with auspicious timings',
                        'तिथि एवं नक्षत्रों सहित हिंदी पंचांग कैलेंडर\nHindi Calendar with Tithis & Nakshatras',
                        'प्रमुख हिंदू त्योहारों की संपूर्ण सूची\nList of Major Hindu Festivals',
                      ]),
                      Gap(18.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _benefitBoxes(List<String> items) {
    return Column(
      children: items.map((text) {
        final parts = text.split('\n');
        final hindiText = parts.isNotEmpty ? parts[0] : '';
        final englishText = parts.length > 1 ? parts[1] : '';

        return Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.95),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColor.mahroonColor.withOpacity(0.6)),
              boxShadow: [
                BoxShadow(
                  color: AppColor.black.withOpacity(0.03),
                  blurRadius: 6.r,
                  offset: Offset(0, 3.h),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.check,
                  color: AppColor.mahroonColor,
                  size: 20.sp,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        hindiText,
                        style: TextStyle(
                          color: AppColor.mahroonColor,
                          fontSize: 14.sp,
                          height: 1.3,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      if (englishText.isNotEmpty) ...[
                        SizedBox(height: 2.h),
                        Text(
                          englishText,
                          style: TextStyle(
                            // color: AppColor.mahroonColor.withOpacity(0.8),
                            fontSize: 14.sp,
                            height: 1.2,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
