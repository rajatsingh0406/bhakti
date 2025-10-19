// ignore_for_file: deprecated_member_use

import 'dart:io';
import 'package:bhakti_bhav/src/application/auth/auth_controller.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/color.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_app_header.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/custom_cache_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  // ✅ Add local loading state
  bool _isUpdating = false;

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _mobileController = TextEditingController();
  final _emailController = TextEditingController();

  // ✅ State dropdown variables
  String? _selectedState;

  // ✅ Indian States List
  final List<String> _indianStates = [
    'Andhra Pradesh',
    'Arunachal Pradesh',
    'Assam',
    'Bihar',
    'Chhattisgarh',
    'Goa',
    'Gujarat',
    'Haryana',
    'Himachal Pradesh',
    'Jharkhand',
    'Karnataka',
    'Kerala',
    'Madhya Pradesh',
    'Maharashtra',
    'Manipur',
    'Meghalaya',
    'Mizoram',
    'Nagaland',
    'Odisha',
    'Punjab',
    'Rajasthan',
    'Sikkim',
    'Tamil Nadu',
    'Telangana',
    'Tripura',
    'Uttar Pradesh',
    'Uttarakhand',
    'West Bengal',
    'Andaman and Nicobar Islands',
    'Chandigarh',
    'Dadra and Nagar Haveli and Daman and Diu',
    'Delhi',
    'Jammu and Kashmir',
    'Ladakh',
    'Lakshadweep',
    'Puducherry',
  ];

  String? imageUrl;
  File? _pickedImageFile;
  final _imagePicker = ImagePicker();
  void _pickedImage(source) async {
    final pickedImage = await _imagePicker.pickImage(
      source: source,
      imageQuality: 75,
      maxHeight: 1024,
      maxWidth: 1024,
    );
    debugPrint(
      "----------Image Picker: Selected Image Path From Camera -----> ${pickedImage!.path}",
    );
    // ignore: unnecessary_null_comparison
    if (pickedImage == null) {
      return;
    }
    setState(() {
      _pickedImageFile = File(pickedImage.path);
    });

    print(_pickedImageFile);
  }

  Future<void> showImagePicker() {
    return showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Material(
            child: SizedBox(
              height: 170,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CupertinoButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      _pickedImage(ImageSource.camera);
                      Navigator.of(context).pop();
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.camera_alt_outlined,
                          size: 30.sp,
                          color: Colors.black,
                        ),
                        SizedBox(height: 5.h),
                        Text("Camera"),
                      ],
                    ),
                  ),
                  CupertinoButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      _pickedImage(ImageSource.gallery);
                      Navigator.of(context).pop();
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.photo, size: 30.sp, color: Colors.black),
                        SizedBox(height: 5.h),
                        Text("Gallery"),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  // ✅ Updated to handle state dropdown
  void _loadUserData() {
    final AuthController authController = Get.find<AuthController>();
    final user = authController.user.value;
    debugPrint('Loaded User Data: $user');

    if (user != null) {
      _nameController.text = user.name ?? '';
      _mobileController.text = user.mobileNumber ?? '';
      _emailController.text = user.email ?? '';
      _selectedState = user.state?.isNotEmpty == true
          ? user.state
          : null; // ✅ Load existing state
    }
  }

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
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              children: [
                CustomAppHeader(title: 'Edit Profile'),

                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          Gap(40.h),

                          // ✅ Profile Avatar
                          Obx(() {
                            final user = authController.user.value;

                            return Container(
                              width: 120.w,
                              height: 120.w,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColor.white,
                                border: Border.all(
                                  color: AppColor.mahroonColor.withOpacity(0.3),
                                  width: 0.5.w,
                                ),
                              ),
                              child: Stack(
                                children: [
                                  // ✅ Profile Image
                                  ClipOval(
                                    child: _pickedImageFile != null
                                        ? Image.file(
                                            File(_pickedImageFile!.path),
                                            width: 150.w,
                                            height: 150.h,
                                            fit: BoxFit.cover,
                                          )
                                        : CustomCacheImage(
                                            imageUrl: user?.imageUrl ?? '',
                                            width: 120.w,
                                            height: 120.w,
                                            fit: BoxFit.cover,
                                          ),
                                  ),

                                  // ✅ Edit Icon
                                  Positioned(
                                    bottom: 5,
                                    right: 5,
                                    child: InkWell(
                                      onTap: () {
                                        showImagePicker();
                                      },
                                      child: Container(
                                        width: 30.w,
                                        height: 30.w,
                                        decoration: BoxDecoration(
                                          color: AppColor.white,
                                          shape: BoxShape.circle,
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(
                                                0.2,
                                              ),
                                              blurRadius: 5,
                                              offset: Offset(0, 2),
                                            ),
                                          ],
                                          border: Border.all(
                                            color: AppColor.mahroonColor
                                                .withOpacity(0.3),
                                            width: 0.5.w,
                                          ),
                                        ),
                                        child: Icon(
                                          Icons.camera_alt,
                                          color: AppColor.mahroonColor,
                                          size: 16.sp,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),

                          Gap(50.h),

                          // ✅ Name Field
                          _buildInputField(
                            controller: _nameController,
                            label: 'Name*',
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Name is required';
                              }
                              return null;
                            },
                          ),

                          Gap(20.h),

                          // ✅ Mobile Number Field
                          _buildInputField(
                            controller: _mobileController,
                            label: 'Mobile number*',
                            keyboardType: TextInputType.phone,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(10),
                            ],
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Mobile number is required';
                              }
                              if (value.length != 10) {
                                return 'Mobile number must be 10 digits';
                              }
                              return null;
                            },
                          ),

                          Gap(20.h),

                          // ✅ Email Field
                          _buildInputField(
                            controller: _emailController,
                            label: 'Email*',
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Email is required';
                              }
                              if (!GetUtils.isEmail(value)) {
                                return 'Please enter a valid email';
                              }
                              return null;
                            },
                          ),

                          Gap(20.h),

                          // ✅ State Dropdown Field
                          _buildStateDropdown(),

                          Gap(40.h),

                          // ✅ Confirm Button
                          SizedBox(
                            width: double.infinity,
                            height: 50.h,
                            child: ElevatedButton(
                              onPressed: _isUpdating
                                  ? null
                                  : () async {
                                      if (_formKey.currentState!.validate()) {
                                        setState(() {
                                          _isUpdating = true;
                                        });

                                        try {
                                          final updatedData = {
                                            'name': _nameController.text.trim(),
                                            'mobileNumber': _mobileController
                                                .text
                                                .trim(),
                                            'email': _emailController.text
                                                .trim(),
                                            'state': _selectedState,
                                            'imageFile': _pickedImageFile,
                                          };

                                          debugPrint(
                                            'Updated Profile Data: $updatedData',
                                          );

                                          // ✅ Await the update
                                          await authController
                                              .updateUserProfile(
                                                authController.token.value,
                                                updatedData,
                                              );

                                          debugPrint(
                                            'Profile updated successfully in UI',
                                          );

                                          // ✅ Show success message
                                          Get.snackbar(
                                            'Success',
                                            'Profile updated successfully!',
                                            snackPosition: SnackPosition.TOP,
                                            backgroundColor: Colors.green,
                                            colorText: Colors.white,
                                            duration: Duration(seconds: 2),
                                          );
                                          debugPrint(
                                            'Profile updated successfully in UI - Snackbar shown',
                                          );

                                          // ✅ Navigate back

                                          // Get.back();
                                          await Future.delayed(
                                            Duration(milliseconds: 200),
                                          );

                                          // ✅ Then navigate back
                                          if (mounted) {
                                            Navigator.of(context).pop();
                                            debugPrint(
                                              'Navigated back after profile update',
                                            );
                                          }
                                          debugPrint(
                                            'Navigated back after profile update',
                                          );
                                        } catch (e) {
                                          debugPrint(
                                            'Error updating profile: $e',
                                          );
                                          Get.snackbar(
                                            'Error',
                                            'Failed to update profile: ${e.toString()}',
                                            snackPosition: SnackPosition.TOP,
                                            backgroundColor: Colors.red,
                                            colorText: Colors.white,
                                            duration: Duration(seconds: 3),
                                          );
                                        } finally {
                                          if (mounted) {
                                            setState(() {
                                              _isUpdating = false;
                                            });
                                          }
                                        }
                                      }
                                    },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _isUpdating
                                    ? Colors.grey
                                    : AppColor.mahroonColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25.r),
                                ),
                                elevation: 5,
                                shadowColor: AppColor.mahroonColor.withOpacity(
                                  0.3,
                                ),
                              ),
                              child: _isUpdating
                                  ? SizedBox(
                                      width: 20.w,
                                      height: 20.h,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                              Colors.white,
                                            ),
                                      ),
                                    )
                                  : Text(
                                      'Confirm',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                            ),
                          ),

                          Gap(30.h),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ✅ Custom Input Field Widget
  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    String? Function(String?)? validator,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.lightOrange.withOpacity(0.9),
        borderRadius: BorderRadius.circular(15.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        validator: validator,
        style: TextStyle(
          color: AppColor.textColor,
          fontSize: 16.sp,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: AppColor.grey, fontSize: 14.sp),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.r),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.r),
            borderSide: BorderSide(
              color: AppColor.mahroonColor.withOpacity(0.5),
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.r),
            borderSide: BorderSide(color: AppColor.mahroonColor, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.r),
            borderSide: BorderSide(color: Colors.red, width: 1),
          ),
          filled: true,
          fillColor: Colors.transparent,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 20.w,
            vertical: 16.h,
          ),
        ),
      ),
    );
  }

  // ✅ State Dropdown Widget
  Widget _buildStateDropdown() {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.lightOrange.withOpacity(0.9),
        borderRadius: BorderRadius.circular(15.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: DropdownButtonFormField<String>(
        value: _selectedState?.isEmpty == true ? null : _selectedState,
        isExpanded: true, // ✅ Key fix for overflow
        items: _indianStates.map((state) {
          return DropdownMenuItem<String>(
            value: state,
            child: Text(
              state,
              style: TextStyle(
                color: AppColor.textColor,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
              overflow: TextOverflow.ellipsis, // ✅ Handle long text
              maxLines: 1,
            ),
          );
        }).toList(),
        onChanged: (value) {
          setState(() {
            _selectedState = value;
          });
        },
        style: TextStyle(
          color: AppColor.textColor,
          fontSize: 16.sp,
          fontWeight: FontWeight.w500,
        ),
        dropdownColor: Colors.white,
        menuMaxHeight: 300.h, // ✅ Limit dropdown height
        icon: Icon(Icons.keyboard_arrow_down, color: AppColor.mahroonColor),
        decoration: InputDecoration(
          labelText: 'State*',
          labelStyle: TextStyle(color: AppColor.grey, fontSize: 14.sp),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.r),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.r),
            borderSide: BorderSide(
              color: AppColor.mahroonColor.withOpacity(0.5),
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.r),
            borderSide: BorderSide(color: AppColor.mahroonColor, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.r),
            borderSide: BorderSide(color: Colors.red, width: 1),
          ),
          filled: true,
          fillColor: Colors.transparent,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 20.w,
            vertical: 16.h,
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'State is required';
          }
          return null;
        },
      ),
    );
  }

  // ✅ Handle Form Submission
  void _handleConfirm() {
    if (_formKey.currentState!.validate()) {
      final updatedData = {
        'name': _nameController.text.trim(),
        'mobileNumber': _mobileController.text.trim(),
        'email': _emailController.text.trim(),
        'state': _selectedState, // ✅ Use selected state from dropdown
      };

      debugPrint('Updated Profile Data: $updatedData');

      // Show success message
      Get.snackbar(
        'Success',
        'Profile updated successfully!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: Duration(seconds: 2),
      );

      // Navigate back
      Get.back();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _mobileController.dispose();
    _emailController.dispose();
    // ✅ No need to dispose _stateController anymore
    super.dispose();
  }
}
