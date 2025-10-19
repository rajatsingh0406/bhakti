// ignore_for_file: deprecated_member_use

import 'package:bhakti_bhav/src/application/auth/auth_controller.dart';
import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_app_header.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_cache_image.dart';
import 'package:bhakti_bhav/src/presentation/profile/edit_profile_screen.dart';
import 'package:bhakti_bhav/src/presentation/profile/widget/common_profile_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find<AuthController>();

    // final List<Map<String, String>> links = const [
    //   {
    //     'title': 'Privacy Policy',
    //     'url': 'https://bhaktibhav.app/privacyPolicy',
    //   },
    //   {
    //     'title': 'Terms & Conditions',
    //     'url': 'https://bhaktibhav.app/termsAndConditions',
    //   },
    // ];
    debugPrint(
      'ProfileScreen rebuilt at ${authController.user.value ?? 'Unknown User'}',
    );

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
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Gap(10.h),
                  CustomAppHeader(title: 'My Profile'),
                  SizedBox(height: 40.h),
                  Obx(() {
                    final user = authController.user.value;

                    return Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            InkWell(
                              onTap: () {
                                Get.toNamed(Routes.editProfile);
                                // Navigator.push(
                                //   context,
                                //   MaterialPageRoute(
                                //     builder: (context) {
                                //       return EditProfileScreen();
                                //     },
                                //   ),
                                // );
                                debugPrint('Edit Profile tapped');
                              },
                              child: Icon(
                                Icons.edit_square,
                                color: AppColor.mahroonColor,
                              ),
                            ),
                            Gap(20.w),
                            InkWell(
                              onTap: () {
                                Get.toNamed(Routes.setting);
                              },
                              child: Icon(
                                Icons.settings,
                                color: AppColor.mahroonColor,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          width: 100.w,
                          height: 100.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColor.mahroonColor.withOpacity(0.3),
                              width: 0.5.w,
                            ),
                          ),
                          child: ClipOval(
                            child: CustomCacheImage(
                              imageUrl: user?.imageUrl ?? '',
                              width: 100.w,
                              height: 100.w,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Gap(50.h),
                        InkWell(
                          onTap: () {
                            Get.toNamed(Routes.subscriptionScreen);
                          },
                          child: Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(
                              horizontal: 16.w,
                              vertical: 12.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppColor.boxColor,
                              border: Border(
                                bottom: BorderSide(
                                  color: AppColor.mahroonColor,
                                  width: 2.h,
                                ),
                              ),
                              borderRadius: BorderRadius.circular(15.r),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Your Premium Plan is Active',
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(
                                        color: AppColor.mahroonColor,
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                                Icon(
                                  Icons.arrow_forward_ios,
                                  color: AppColor.mahroonColor,
                                ),
                              ],
                            ),
                          ),
                        ),
                        Gap(20.h),
                        CommonProfileBox(
                          title: 'Name',
                          value: user?.name ?? 'N/A',
                        ),
                        Gap(20.h),
                        CommonProfileBox(
                          title: 'Mobile Number',
                          value: user?.mobileNumber ?? 'N/A',
                        ),
                        Gap(20.h),
                        CommonProfileBox(
                          title: 'Email',
                          value: user?.email ?? 'Not Provided',
                        ),
                        Gap(20.h),
                        CommonProfileBox(
                          title: 'State',
                          value: user?.state ?? 'Not Provided',
                        ),

                        // // ✅ User Name
                        // Text(
                        //   user?.name ?? 'Unknown User',
                        //   style: TextStyle(
                        //     color: AppColor.mahroonColor,
                        //     fontSize: 22.sp,
                        //     fontWeight: FontWeight.bold,
                        //   ),
                        //   textAlign: TextAlign.center,
                        // ),

                        // Gap(8.h),

                        // // ✅ Mobile Number
                        // if (user?.mobileNumber != null &&
                        //     user!.mobileNumber!.isNotEmpty)
                        //   Container(
                        //     padding: EdgeInsets.symmetric(
                        //       horizontal: 16.w,
                        //       vertical: 8.h,
                        //     ),
                        //     decoration: BoxDecoration(
                        //       color: AppColor.lightOrange.withOpacity(0.2),
                        //       borderRadius: BorderRadius.circular(20.r),
                        //     ),
                        //     child: Row(
                        //       mainAxisSize: MainAxisSize.min,
                        //       children: [
                        //         Icon(
                        //           Icons.phone,
                        //           size: 16.sp,
                        //           color: AppColor.mahroonColor,
                        //         ),
                        //         Gap(8.w),
                        //         Text(
                        //           '+91 ${user.mobileNumber}',
                        //           style: TextStyle(
                        //             color: AppColor.mahroonColor,
                        //             fontSize: 16.sp,
                        //             fontWeight: FontWeight.w500,
                        //           ),
                        //         ),
                        //       ],
                        //     ),
                        //   ),

                        // Gap(12.h),

                        // // ✅ Subscription Status
                        // Container(
                        //   padding: EdgeInsets.symmetric(
                        //     horizontal: 16.w,
                        //     vertical: 8.h,
                        //   ),
                        //   decoration: BoxDecoration(
                        //     color: (user?.hasActivePlan ?? false)
                        //         ? Colors.green.withOpacity(0.1)
                        //         : Colors.orange.withOpacity(0.1),
                        //     borderRadius: BorderRadius.circular(20.r),
                        //     border: Border.all(
                        //       color: (user?.hasActivePlan ?? false)
                        //           ? Colors.green.withOpacity(0.3)
                        //           : Colors.orange.withOpacity(0.3),
                        //     ),
                        //   ),
                        //   child: Row(
                        //     mainAxisSize: MainAxisSize.min,
                        //     children: [
                        //       Icon(
                        //         (user?.hasActivePlan ?? false)
                        //             ? Icons.check_circle
                        //             : Icons.info_outline,
                        //         size: 16.sp,
                        //         color: (user?.hasActivePlan ?? false)
                        //             ? Colors.green
                        //             : Colors.orange,
                        //       ),
                        //       Gap(8.w),
                        //       Text(
                        //         (user?.hasActivePlan ?? false)
                        //             ? 'Premium Member'
                        //             : 'Free User',
                        //         style: TextStyle(
                        //           color: (user?.hasActivePlan ?? false)
                        //               ? Colors.green
                        //               : Colors.orange,
                        //           fontSize: 14.sp,
                        //           fontWeight: FontWeight.w500,
                        //         ),
                        //       ),
                        //     ],
                        //   ),
                        // ),
                      ],
                    );
                  }),
                  // FutureBuilder(
                  //   future: authController.getUserDetails(
                  //     authController.token.value,
                  //   ),
                  //   builder: (context, snapshot) {
                  //     if (snapshot.connectionState == ConnectionState.waiting) {
                  //       return const CircularProgressIndicator();
                  //     } else if (snapshot.hasError) {
                  //       return Text('Error: ${snapshot.error}');
                  //     } else if (!snapshot.hasData) {
                  //       return const Text('No user data available');
                  //     } else {
                  //       final UserModel user = snapshot.data!;
                  //       return Column(
                  //         children: [
                  //           Text(
                  //             'Hello, ${user.name}',
                  //             style: TextStyle(
                  //               color: AppColor.mahroonColor,
                  //               fontSize: 20.sp,
                  //               fontWeight: FontWeight.bold,
                  //             ),
                  //           ),
                  //           Gap(5.h),
                  //           Container(
                  //             width: 100.w,
                  //             height: 100.w,
                  //             decoration: BoxDecoration(
                  //               shape: BoxShape.circle,
                  //               border: Border.all(
                  //                 color: AppColor.mahroonColor.withOpacity(
                  //                   0.5.sp,
                  //                 ),
                  //                 width: 0.5.sp,
                  //               ),
                  //             ),
                  //             child: ClipOval(
                  //               child: CustomCacheImage(
                  //                 imageUrl: user.imageUrl ?? '',
                  //                 width: 100.w,
                  //                 height: 100.w,
                  //                 fit: BoxFit.cover,
                  //               ),
                  //             ),
                  //           ),
                  //           CustomCacheImage(imageUrl: user.imageUrl ?? ''),
                  //           Gap(10.h),
                  //           Text(
                  //             user.mobileNumber ?? 'No mobile number provided',
                  //             style: TextStyle(
                  //               color: AppColor.mahroonColor,
                  //               fontSize: 16.sp,
                  //             ),
                  //           ),
                  //         ],
                  //       );
                  //     }
                  //   },
                  // ),

                  // // Privacy Policy and Terms & Conditions
                  // ListView.builder(
                  //   shrinkWrap: true,
                  //   itemCount: links.length,
                  //   // separatorBuilder: (_, __) => SizedBox(height: 10.h),
                  //   itemBuilder: (context, index) {
                  //     final item = links[index];
                  //     return ListTile(
                  //       tileColor: AppColor.white.withOpacity(0.8),
                  //       shape: RoundedRectangleBorder(
                  //         borderRadius: BorderRadius.circular(12.r),
                  //       ),
                  //       title: Text(
                  //         item['title'] ?? '',
                  //         style: TextStyle(
                  //           color: AppColor.mahroonColor,
                  //           fontWeight: FontWeight.w600,
                  //         ),
                  //       ),
                  //       trailing: Icon(
                  //         Icons.arrow_forward_ios,
                  //         color: AppColor.mahroonColor,
                  //       ),
                  //       onTap: () {
                  //         launchUrl(
                  //           Uri.parse(item['url'] ?? ''),
                  //           mode: LaunchMode.externalApplication,
                  //         );
                  //         debugPrint('Tapped on ${item['url']}');
                  //       },
                  //     );
                  //   },
                  // ),
                  // authController.isUserLoggedIn.value == false
                  //     ? ListTile(
                  //         tileColor: AppColor.white.withOpacity(0.8),
                  //         shape: RoundedRectangleBorder(
                  //           borderRadius: BorderRadius.circular(12.r),
                  //         ),
                  //         title: Text(
                  //           'Login',
                  //           style: TextStyle(
                  //             color: AppColor.mahroonColor,
                  //             fontWeight: FontWeight.w600,
                  //           ),
                  //         ),
                  //         trailing: Icon(
                  //           Icons.arrow_forward_ios,
                  //           color: AppColor.mahroonColor,
                  //         ),
                  //         onTap: () async {
                  //           // Navigate to login
                  //           Get.toNamed(Routes.login);
                  //         },
                  //       )
                  //     : SizedBox(),

                  // authController.isUserLoggedIn.value != false
                  //     ? ListTile(
                  //         tileColor: AppColor.white.withOpacity(0.8),
                  //         shape: RoundedRectangleBorder(
                  //           borderRadius: BorderRadius.circular(12.r),
                  //         ),
                  //         title: Text(
                  //           'Logout',
                  //           style: TextStyle(
                  //             color: AppColor.mahroonColor,
                  //             fontWeight: FontWeight.w600,
                  //           ),
                  //         ),
                  //         trailing: Icon(
                  //           Icons.arrow_forward_ios,
                  //           color: AppColor.mahroonColor,
                  //         ),
                  //         onTap: () async {
                  //           // Navigate to login
                  //           authController.logout();
                  //         },
                  //       )
                  //     : SizedBox(),

                  // // Subscription button
                  // ListTile(
                  //   tileColor: AppColor.white.withOpacity(0.8),
                  //   shape: RoundedRectangleBorder(
                  //     borderRadius: BorderRadius.circular(12.r),
                  //   ),
                  //   title: Text(
                  //     'Subscription',
                  //     style: TextStyle(
                  //       color: AppColor.mahroonColor,
                  //       fontWeight: FontWeight.w600,
                  //     ),
                  //   ),
                  //   trailing: Icon(
                  //     Icons.arrow_forward_ios,
                  //     color: AppColor.mahroonColor,
                  //   ),
                  //   onTap: () {
                  //     Get.toNamed(Routes.subscriptionScreen);
                  //   },
                  // ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Widget _buildUserProfile(UserModel user) {
  //   return Column(
  //     children: [
  //       // ✅ Profile Image
  //       Container(
  //         width: 100.w,
  //         height: 100.w,
  //         decoration: BoxDecoration(
  //           shape: BoxShape.circle,
  //           border: Border.all(
  //             color: AppColor.mahroonColor.withOpacity(0.3),
  //             width: 3.w,
  //           ),
  //           boxShadow: [
  //             BoxShadow(
  //               color: Colors.black.withOpacity(0.1),
  //               blurRadius: 8,
  //               offset: Offset(0, 2),
  //             ),
  //           ],
  //         ),
  //         child: ClipOval(
  //           child: user.imageUrl != null && user.imageUrl!.isNotEmpty
  //               ? CustomCacheImage(
  //                   imageUrl: user.imageUrl!,
  //                   width: 100.w,
  //                   height: 100.w,
  //                   fit: BoxFit.cover,
  //                 )
  //               : Container(
  //                   color: AppColor.mahroonColor.withOpacity(0.1),
  //                   child: Icon(
  //                     Icons.person,
  //                     size: 50.sp,
  //                     color: AppColor.mahroonColor,
  //                   ),
  //                 ),
  //         ),
  //       ),

  //       Gap(16.h),

  //       // ✅ User Name
  //       Text(
  //         user.name ?? 'Unknown User',
  //         style: TextStyle(
  //           color: AppColor.mahroonColor,
  //           fontSize: 22.sp,
  //           fontWeight: FontWeight.bold,
  //         ),
  //         textAlign: TextAlign.center,
  //       ),

  //       Gap(8.h),

  //       // ✅ Mobile Number
  //       if (user.mobileNumber != null && user.mobileNumber!.isNotEmpty)
  //         Container(
  //           padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
  //           decoration: BoxDecoration(
  //             color: AppColor.lightOrange.withOpacity(0.2),
  //             borderRadius: BorderRadius.circular(20.r),
  //           ),
  //           child: Row(
  //             mainAxisSize: MainAxisSize.min,
  //             children: [
  //               Icon(Icons.phone, size: 16.sp, color: AppColor.mahroonColor),
  //               Gap(8.w),
  //               Text(
  //                 '+91 ${user.mobileNumber}',
  //                 style: TextStyle(
  //                   color: AppColor.mahroonColor,
  //                   fontSize: 16.sp,
  //                   fontWeight: FontWeight.w500,
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),

  //       Gap(12.h),

  //       // ✅ Subscription Status
  //       Container(
  //         padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
  //         decoration: BoxDecoration(
  //           color: (user.hasActivePlan ?? false)
  //               ? Colors.green.withOpacity(0.1)
  //               : Colors.orange.withOpacity(0.1),
  //           borderRadius: BorderRadius.circular(20.r),
  //           border: Border.all(
  //             color: (user.hasActivePlan ?? false)
  //                 ? Colors.green.withOpacity(0.3)
  //                 : Colors.orange.withOpacity(0.3),
  //           ),
  //         ),
  //         child: Row(
  //           mainAxisSize: MainAxisSize.min,
  //           children: [
  //             Icon(
  //               (user.hasActivePlan ?? false)
  //                   ? Icons.check_circle
  //                   : Icons.info_outline,
  //               size: 16.sp,
  //               color: (user.hasActivePlan ?? false)
  //                   ? Colors.green
  //                   : Colors.orange,
  //             ),
  //             Gap(8.w),
  //             Text(
  //               (user.hasActivePlan ?? false) ? 'Premium Member' : 'Free User',
  //               style: TextStyle(
  //                 color: (user.hasActivePlan ?? false)
  //                     ? Colors.green
  //                     : Colors.orange,
  //                 fontSize: 14.sp,
  //                 fontWeight: FontWeight.w500,
  //               ),
  //             ),
  //           ],
  //         ),
  //       ),
  //     ],
  //   );
  // }

  // void _showLogoutDialog(BuildContext context, AuthController authController) {
  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return AlertDialog(
  //         title: Text(
  //           'Confirm Logout',
  //           style: TextStyle(
  //             color: AppColor.mahroonColor,
  //             fontWeight: FontWeight.bold,
  //           ),
  //         ),
  //         content: Text(
  //           'Are you sure you want to logout?',
  //           style: TextStyle(color: AppColor.textColor),
  //         ),
  //         actions: [
  //           TextButton(
  //             onPressed: () => Get.back(),
  //             child: Text('Cancel', style: TextStyle(color: AppColor.grey)),
  //           ),
  //           TextButton(
  //             onPressed: () async {
  //               Get.back(); // Close dialog
  //               await authController.logout();

  //               ScaffoldMessenger.of(context).showSnackBar(
  //                 SnackBar(
  //                   content: Text('Logged out successfully'),
  //                   backgroundColor: Colors.green,
  //                 ),
  //               );
  //             },
  //             child: Text(
  //               'Logout',
  //               style: TextStyle(
  //                 color: AppColor.red,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //             ),
  //           ),
  //         ],
  //       );
  //     },
  //   );
  // }
}
