import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/core/utils/shared_preference.dart';
import 'package:bhakti_bhav/src/data/model/user/updated_user_model.dart';
import 'package:bhakti_bhav/src/data/model/user/user_model.dart';
import 'package:bhakti_bhav/src/domain/repository/auth/authentication_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  static AuthController get to => Get.find();
  final AuthenticationRepository _authRepository;
  AuthController(this._authRepository);

  RxBool isLoading = false.obs;
  RxString mobileNumber = ''.obs;
  RxString otp = ''.obs;
  RxString token = ''.obs;
  Rx<UserModel?> user = Rx<UserModel?>(null);

  // Add this reactive variable
  RxBool isUserLoggedIn = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Check login status when controller initializes
    checkLoginStatus();
  }

  // Add this method to check login status
  Future<void> checkLoginStatus() async {
    try {
      final loginStatus = await PrefManager.getLoggedInStatus();
      isUserLoggedIn.value = loginStatus;
      debugPrint('Login status checked: ${isUserLoggedIn.value}');

      // If user is logged in, get their token and user details
      if (loginStatus) {
        final accessToken = await PrefManager.getUserAccessToken();
        if (accessToken != null && accessToken.isNotEmpty) {
          token.value = accessToken;
          try {
            await getUserDetails(accessToken);
          } catch (e) {
            debugPrint('Failed to fetch user details on init: $e');
          }
        }
      }
    } catch (e) {
      debugPrint('Error checking login status: $e');
      isUserLoggedIn.value = false;
    }
  }

  Future<void> generateOtp(String number) async {
    final result = await _authRepository.generateOtp(number);
    if (result != null && result['success'] == true) {
      mobileNumber.value = number;
      otp.value = result['otp'];
      Get.toNamed(Routes.otp);
    } else {
      debugPrint('OTP Generation Failed: ${result?['message']}');
    }
    debugPrint('OTP Generation Result: $result');
  }

  Future<void> verifyOtp(String otp) async {
    try {
      isLoading.value = true; // ✅ Set loading state
      debugPrint('Verifying OTP for mobile: ${mobileNumber.value}');
      debugPrint('OTP being verified: $otp');

      final result = await _authRepository.verifyOtp(
        mobileNumber.value,
        otp,
      );

      debugPrint('OTP Verification Result: $result');

      // ✅ Check for successful verification
      if (result != null && result['success'] == true) {
        debugPrint('✅ OTP Verification Successful');

        token.value = result['token'];
        debugPrint('Token received: ${token.value}');

        // Save token and login status
        await PrefManager.setUserAccessToken(token.value);
        await PrefManager.setLoggedInStatusTrue();
        isUserLoggedIn.value = true;

        // Get user details
        await getUserDetails(token.value);

        // Navigate to home only after successful verification
        Get.offAllNamed(Routes.home);
        debugPrint('✅ Successfully navigated to home screen');
      } else {
        // ✅ Handle OTP verification failure
        debugPrint('❌ OTP Verification Failed: ${result?['message']}');
        String errorMessage =
            result?['message'] ?? 'Invalid OTP. Please try again.';

        // Show error message to user
        Get.snackbar(
          'Verification Failed',
          errorMessage,
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red,
          colorText: Colors.white,
          duration: Duration(seconds: 3),
          icon: Icon(Icons.error, color: Colors.white),
        );

        // Optionally clear the OTP field for retry
        otp = '';
      }
    } catch (e) {
      debugPrint('❌ Exception during OTP verification: $e');

      // Handle network or other errors
      Get.snackbar(
        'Error',
        'Something went wrong. Please try again.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: Duration(seconds: 3),
        icon: Icon(Icons.error, color: Colors.white),
      );

      // Clear OTP on error
      otp = '';
    } finally {
      isLoading.value = false; // ✅ Always reset loading state
    }
  }

  Future<UserModel> getUserDetails(String token) async {
    debugPrint('Fetching user details with token: $token');
    final userDetails = await _authRepository.getUserDetails(token);
    debugPrint('User Details fetched successfully --- ${userDetails.toJson()}');
    debugPrint('User Details: $userDetails');
    user.value = userDetails;
    return userDetails;
  }

  Future<UpdatedUserModel> updateUserProfile(
    String token,
    Map<String, dynamic> updatedData,
  ) async {
    try {
      isLoading.value = true; // ✅ Set loading state
      debugPrint('Updating user profile with token: $token');
      debugPrint('Updated Data: $updatedData');

      final updatedUserDetails = await _authRepository.updateUserProfile(
        token,
        updatedData,
      );

      debugPrint(
        'User Profile updated successfully --- ${updatedUserDetails.toJson()}',
      );
      debugPrint('Updated User Details: ${updatedUserDetails.data?.doc}');

      if (updatedUserDetails.data?.doc != null) {
        user.value = updatedUserDetails.data!.doc!.toUserModel();
        debugPrint('UserModel updated successfully: ${user.value.toString()}');
      }

      return updatedUserDetails;
    } catch (e) {
      debugPrint('Error updating user profile: $e');
      rethrow; // ✅ Rethrow error to be handled in UI
    } finally {
      isLoading.value = false; // ✅ Always reset loading state
    }
  }

  // Add logout method
  Future<void> logout() async {
    try {
      isLoading.value = true;

      // Clear all stored data
      await PrefManager.setLoggedInStatusFalse();

      // Update reactive variables
      isUserLoggedIn.value = false;
      mobileNumber.value = '';
      otp.value = '';
      token.value = '';
      await PrefManager.removeUserData();
      Get.offAllNamed(Routes.home);

      debugPrint('User logged out successfully');
    } catch (e) {
      debugPrint('Error during logout: $e');
    } finally {
      isLoading.value = false;
    }
  }
}

// Add this extension at the end of your updated_user_model.dart file
extension DocToUserModel on Doc {
  UserModel toUserModel() {
    return UserModel(
      id: id,
      name: name,
      mobileNumber: mobileNumber,
      gender: gender,
      isVerified: isVerified,
      otp: otp,
      otpExpiry: otpExpiry,
      role: role,
      active: active,
      isDeleted: isDeleted,
      loginAttempts: loginAttempts,
      lockUntil: lockUntil,
      imageUrl: imageUrl,
      createdAt: createdAt,
      updatedAt: updatedAt,
      v: v,
      otpExpiresAt: otpExpiresAt,
      birthPlace: birthPlace,
      dateOfBirth: dateOfBirth,
      email: email,
      state: state,
      timeOfBirth: timeOfBirth,
      userModelId: id, // Use id as userModelId
    );
  }
}
