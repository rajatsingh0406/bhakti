import 'package:bhakti_bhav/src/data/model/home/jaap_mala_model.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_box_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class JapmalaDetailScreen extends StatefulWidget {
  const JapmalaDetailScreen({super.key, required this.japMala});
  final JapMalaData japMala;

  @override
  State<JapmalaDetailScreen> createState() => _JapmalaDetailScreenState();
}

class _JapmalaDetailScreenState extends State<JapmalaDetailScreen> {
  late final PageController _pageController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  double _getAdaptiveFontSize(String text) {
    // You can adjust the logic here to fit your needs
    if (text.length <= 10) {
      return 24.sp;
    } else if (text.length <= 20) {
      return 22.sp;
    } else {
      return 20.sp;
    }
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.japMala.names?.length ?? 0;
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
                // JapMalaAppHeader(title: widget.japMala.title?.hi ?? ''),
                CustomBoxAppHeader(
                  titleHindi: widget.japMala.title?.hi ?? '',
                  titleEnglish: widget.japMala.title?.en ?? '',
                  subtitle: 'जाप माला (Jaap Maala)',
                ),
                Gap(30.h),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: total,
                    onPageChanged: (i) => setState(() => _currentIndex = i),
                    itemBuilder: (context, index) {
                      final name = widget.japMala.names?[index];
                      return Column(
                        // mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // counter above leaf
                          Text(
                            '${_currentIndex + 1}/$total',
                            style: Theme.of(context).textTheme.headlineLarge
                                ?.copyWith(
                                  color: AppColor.mahroonColor,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 18.sp,
                                ),
                          ),
                          // Gap(12.h),
                          Spacer(),
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              Image.asset(
                                'assets/newAssets/jaapMala_leaf.png',
                                height: 250.h,
                                fit: BoxFit.contain,
                              ),
                              Container(
                                width: 170.w,
                                constraints: BoxConstraints(maxHeight: 90.h),
                                padding: EdgeInsets.symmetric(horizontal: 12.w),
                                child: Text(
                                  name?.name?.hi ?? '',
                                  maxLines: 2,
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(
                                        color: AppColor.mahroonColor,
                                        fontSize: _getAdaptiveFontSize(
                                          name?.name?.hi ?? '',
                                        ),
                                        fontWeight: FontWeight.bold,
                                        height: 1.2,
                                      ),
                                  textAlign: TextAlign.center,
                                  // overflow: TextOverflow.ellipsis,
                                ),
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
                            name?.meaning?.hi ?? '',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                                  color: AppColor.mahroonColor,
                                  fontSize: 16.sp,
                                ),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            name?.meaning?.en ?? '',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: AppColor.mahroonColor,
                                  fontSize: 14.sp,
                                ),
                            textAlign: TextAlign.center,
                          ),
                          Gap(150.h),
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
