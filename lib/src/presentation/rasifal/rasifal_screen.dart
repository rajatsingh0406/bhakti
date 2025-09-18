// ignore_for_file: deprecated_member_use

import 'package:bhakti_bhav/src/application/home/home_controller.dart';
import 'package:bhakti_bhav/src/data/model/home/rasifal_model.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_app_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class RasifalScreen extends StatelessWidget {
  const RasifalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController homeController = Get.find<HomeController>();
    return Scaffold(
      // appBar: AppBar(title: Text(AppLocalizations.of(context)!.vrat)),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/home_page.png'),
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.sp, vertical: 10.sp),
            child: Column(
              children: [
                CommonAppHeader(
                  title: 'आज का राशिफल (Aaj Ka Rashifal)'
                ),
                Expanded(
                  child: StreamBuilder<List<RashifalModel>>(
                    stream: homeController.fetchRashifalData(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        return Center(
                          child: Text('No Rashifal data available'),
                        );
                      } else {
                        // final rashifal = snapshot.data!;
                        final List<RashifalItem> rashifalItems = snapshot.data!
                            .expand(
                              (model) => (model.rashifal?.values ?? [])
                                  .cast<RashifalItem>(),
                            )
                            .toList();
                        return Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.sp,
                            vertical: 30.sp,
                          ),
                          child: GridView.builder(
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3,
                                  // childAspectRatio: 0.8,
                                  mainAxisExtent: 110.h,
                                  crossAxisSpacing: 20,
                                  mainAxisSpacing: 20,
                                ),
                            itemCount: rashifalItems.length,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              final rashifalItem = rashifalItems[index];
                              debugPrint(
                                'Rashifal Item: ${rashifalItem.imageUrl}',
                              );
                              return InkWell(
                                onTap: () {
                                  
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return Dialog(
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              16.r,
                                            ),
                                          ),
                                          child: Padding(
                                            padding: EdgeInsets.all(16.sp),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Image.asset(
                                                  rashifalItem.imageUrl ?? '',
                                                  height: 60.h,
                                                  width: 60.h,
                                                  color: AppColor.mahroonColor,
                                                ),
                                                Gap(10.h),
                                                Text(
                                                  '${rashifalItem.title?[Get.locale?.languageCode] ?? ''} (${rashifalItem.title?['en'] ?? ''})',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 18.sp,
                                                    color:
                                                        AppColor.mahroonColor,
                                                  ),
                                                  textAlign: TextAlign.center,
                                                ),
                                                Gap(10.h),
                                                ...List<Widget>.from(
                                                  (rashifalItem
                                                              .rasifal?[Get
                                                                  .locale
                                                                  ?.languageCode]
                                                              ?.split('\n') ??
                                                          [])
                                                      .map(
                                                        (line) => Row(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              '• ',
                                                              style: TextStyle(
                                                                fontSize: 14.sp,
                                                                color: AppColor
                                                                    .mahroonColor,
                                                              ),
                                                            ),
                                                            Expanded(
                                                              child: Text(
                                                                line,
                                                                style: TextStyle(
                                                                  fontSize:
                                                                      14.sp,
                                                                  color: AppColor
                                                                      .black,
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                ),
                                                Gap(10.h),
                                                ...List<Widget>.from(
                                                  (rashifalItem.rasifal?['en']
                                                              ?.split('\n') ??
                                                          [])
                                                      .map(
                                                        (line) => Row(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              '• ',
                                                              style: TextStyle(
                                                                fontSize: 14.sp,
                                                                color: AppColor
                                                                    .mahroonColor,
                                                              ),
                                                            ),
                                                            Expanded(
                                                              child: Text(
                                                                line,
                                                                style: TextStyle(
                                                                  fontSize:
                                                                      14.sp,
                                                                  color: AppColor
                                                                      .black,
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                ),
                                                Gap(20.h),
                                                ElevatedButton(
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor:
                                                        AppColor.mahroonColor,
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            24.r,
                                                          ),
                                                    ),
                                                  ),
                                                  onPressed: () => Navigator.of(
                                                    context,
                                                  ).pop(),
                                                  child: Text(
                                                    'Close',
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppColor.mahroonColor,
                                    borderRadius: BorderRadius.circular(20.r),
                                    boxShadow: [
                                      BoxShadow(
                                        color: AppColor.black.withOpacity(0.25),
                                        blurRadius: 4.r,
                                        offset: Offset(0, 2.h),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Gap(10.h),
                                      Image.asset(
                                        rashifalItem.imageUrl!,
                                        width: 50.h,
                                        height: 50.h,
                                        fit: BoxFit.cover,
                                      ),
                                      Gap(10.h),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 10.sp,
                                        ),
                                        child: Center(
                                          child: Text(
                                            rashifalItem.title?[Get
                                                    .locale
                                                    ?.languageCode] ??
                                                '',
                                            // textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: 14.sp,
                                              // fontWeight: FontWeight.bold,
                                              color: AppColor.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 10.sp,
                                        ),
                                        child: Center(
                                          child: Text(
                                            rashifalItem.title?['en'] ?? '',
                                            // textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: 12.sp,
                                              // fontWeight: FontWeight.bold,
                                              color: AppColor.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      }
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
