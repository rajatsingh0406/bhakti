// ignore_for_file: deprecated_member_use

import 'package:bhakti_bhav/src/application/arti/arti_controller.dart';
import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/data/model/arti/arti_model.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_app_header.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/common_image_text_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ArtiScreen extends StatelessWidget {
  const ArtiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ArtiController artiController = Get.find<ArtiController>();
    return Scaffold(
      // appBar: AppBar(title: Text(AppLocalizations.of(context)!.vrat)),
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
                CommonAppHeader(title: 'आरती (Arti)'),
                Gap(20.h),
                Expanded(
                  child: FutureBuilder<ArtiModel?>(
                    future: artiController.fetchArtiData(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      } else if (!snapshot.hasData) {
                        return Center(child: Text('No Chalisa data available'));
                      } else {
                        final artiList = snapshot.data?.data ?? [];
                        return ListView.separated(
                          itemCount: artiList.length,
                          itemBuilder: (context, index) {
                            final arti = artiList[index];
                            debugPrint(
                              'Arti model length: ${arti.accessType} ---- ${arti.id}',
                            );
                            final isPaidItem = arti.accessType == 'paid';
                            return Stack(
                              children: [
                                CommonImageTextBox(
                                  onTap: () {
                                    if (isPaidItem) {
                                      
                                      Get.toNamed(Routes.subscriptionScreen);
                                      return;
                                    }

                                    Get.toNamed(
                                      Routes.singleArti,
                                      arguments: {'page': arti.id??''},
                                    );
                                  },
                                  imageUrl: arti.imageUrl ?? '',
                                  hindiTitle: arti.name?.hi ?? '',
                                  englishTitle: arti.name?.en ?? '',
                                  isPaid: arti.accessType,
                                ),
                                // if (isPaidItem) CardBlurWidget(),
                              ],
                            );
                          },
                          separatorBuilder: (context, index) => Gap(20.sp),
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
