import 'package:bhakti_bhav/src/application/auth/auth_controller.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_app_header.dart';
import 'package:flutter/material.dart';
import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  final List<Map<String, String>> links = const [
    {'title': 'Privacy Policy', 'url': 'https://bhaktibhav.app/privacyPolicy'},
    {
      'title': 'Terms & Conditions',
      'url': 'https://bhaktibhav.app/termsAndConditions',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find<AuthController>();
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
            padding: EdgeInsets.symmetric(horizontal: 24.sp),
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomAppHeader(title: 'My Settings'),
                SizedBox(height: 40),
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: links.length,
                  // separatorBuilder: (_, __) => SizedBox(height: 10.h),
                  itemBuilder: (context, index) {
                    final item = links[index];
                    return ListTile(
                      tileColor: AppColor.white.withOpacity(0.8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      title: Text(
                        item['title'] ?? '',
                        style: TextStyle(
                          color: AppColor.mahroonColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      trailing: Icon(
                        Icons.arrow_forward_ios,
                        color: AppColor.mahroonColor,
                      ),
                      onTap: () {
                        launchUrl(
                          Uri.parse(item['url'] ?? ''),
                          mode: LaunchMode.externalApplication,
                        );
                        debugPrint('Tapped on ${item['url']}');
                      },
                    );
                  },
                ),
                authController.isUserLoggedIn.value == false
                    ? ListTile(
                        tileColor: AppColor.white.withOpacity(0.8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        title: Text(
                          'Login',
                          style: TextStyle(
                            color: AppColor.mahroonColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          color: AppColor.mahroonColor,
                        ),
                        onTap: () async {
                          // Navigate to login
                          Get.toNamed(Routes.login);
                        },
                      )
                    : SizedBox(),

                authController.isUserLoggedIn.value != false
                    ? ListTile(
                        tileColor: AppColor.white.withOpacity(0.8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        title: Text(
                          'Logout',
                          style: TextStyle(
                            color: AppColor.mahroonColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          color: AppColor.mahroonColor,
                        ),
                        onTap: () async {
                          // Navigate to login
                          authController.logout();
                        },
                      )
                    : SizedBox(),

                // Subscription button
                ListTile(
                  tileColor: AppColor.white.withOpacity(0.8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  title: Text(
                    'Subscription',
                    style: TextStyle(
                      color: AppColor.mahroonColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    color: AppColor.mahroonColor,
                  ),
                  onTap: () {
                    Get.toNamed(Routes.subscriptionScreen);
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
