// ignore_for_file: unused_field

import 'package:bhakti_bhav/src/core/api/api_calling.dart';
import 'package:bhakti_bhav/src/core/api/app_constant.dart';
import 'package:bhakti_bhav/src/core/utils/enum.dart';
import 'package:bhakti_bhav/src/core/utils/logger.dart';
import 'package:bhakti_bhav/src/data/model/user/updated_user_model.dart';
import 'package:bhakti_bhav/src/data/model/user/user_model.dart';
import 'package:bhakti_bhav/src/domain/repository/auth/authentication_repository.dart';
import 'package:flutter/widgets.dart';

class AuthenticationRepositoryImpl implements AuthenticationRepository {
  final ApiCalling _api;

  AuthenticationRepositoryImpl(this._api);

  // final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Collection names
  static const String vendorCredentialsCollection = 'vendor_credential';
  static const String vendorsCollection = 'vendor';

  // @override
  // Future<void> generateOtp(String mobileNumber) async {
  //   Logger.log(
  //     'Starting OTP generation process for mobile number: $mobileNumber',
  //   );
  //   Logger.log('Attempting OTP generation...');
  //   try {
  //     // Call API to generate OTP
  //     final response = await _api.callApi(
  //       apiTypes: ApiTypes.post,
  //       url: AppConstant.baseUrl,
  //       data: {'mobileNumber': mobileNumber},
  //     );

  //     if (response.statusCode == 200) {
  //       Logger.log('Login successful');

  //       // Handle OTP success logic here if needed
  //     } else {
  //       Logger.logError('Login failed: ${response.error}');
  //       // Handle OTP failure logic here if needed
  //     }
  //   } catch (e) {
  //     Logger.logError('Error during login: $e');
  //     // Handle error logic here if needed
  //   }
  // }

  @override
  Future<Map<String, dynamic>?> generateOtp(String mobileNumber) async {
    Logger.log(
      'Starting OTP generation process for mobile number: $mobileNumber',
    );
    try {
      final response = await _api.callApi(
        apiTypes: ApiTypes.post,
        url: AppConstant.generateOtp,
        data: {'mobile': mobileNumber},
      );

      Logger.log('API Response: ${response.response!.data}');

      if (response.statusCode == 201) {
        final responseData = response.response!.data;

        if (responseData['success'] == true) {
          Logger.log('OTP sent successfully');

          // Return the response data directly
          return {
            'success': true,
            'message': responseData['message'],
            'otp': responseData['otp'],
            'userId': responseData['userId'],
          };
        } else {
          Logger.logError('OTP generation failed: ${responseData['message']}');
          return {'success': false, 'message': responseData['message']};
        }
      } else {
        Logger.logError('API call failed with status: ${response.statusCode}');
        return {
          'success': false,
          'message': 'Failed to send OTP',
          'statusCode': response.statusCode,
        };
      }
    } catch (e) {
      Logger.logError('Error during OTP generation: $e');
      return {
        'success': false,
        'message': 'An error occurred. Please try again.',
      };
    }
  }

  @override
  Future<Map<String, dynamic>?> verifyOtp(
    String mobileNumber,
    String otp,
  ) async {
    Logger.log(
      'Starting OTP verification process for mobile number: $mobileNumber',
    );
    try {
      final response = await _api.callApi(
        apiTypes: ApiTypes.post,
        url: AppConstant.verifyOtp,
        data: {'mobile': mobileNumber, 'otp': otp},
      );

      Logger.log('API Response: ${response.response!.data}');

      if (response.statusCode == 201 || response.statusCode == 200) {
        final responseData = response.response!.data;
        Logger.log('Response Data: $responseData');

        // Return success with token
        return {
          'success': true, // ✅ Add this field
          'token': responseData['token'],
          'message': 'OTP verified successfully',
        };
      } else {
        Logger.logError('API call failed with status: ${response.statusCode}');
        return {
          'success': false,
          'message': 'Failed to verify OTP',
          'statusCode': response.statusCode,
        };
      }
    } catch (e) {
      Logger.logError('Error during OTP verification: $e');
      return {
        'success': false,
        'message': 'An error occurred. Please try again.',
      };
    }
  }

  @override
  Future<UserModel> getUserDetails(String token) async {
    Logger.log('Fetching user details with token: $token');
    try {
      final response = await _api.callApi(
        apiTypes: ApiTypes.get,
        url: AppConstant.userDetails,
        token: token,
      );

      Logger.log('API Response: ${response.response!.data}');

      if (response.statusCode == 200) {
        final responseData = response.response!.data;
        Logger.log('Response Data User Details: $responseData');

        // Since the response is direct user data (not wrapped in success field)
        // Parse user data directly from responseData
        final userData = UserModel.fromJson(responseData);

        Logger.log('User details fetched successfully: ${userData.name}');
        return userData;
      } else {
        Logger.logError('API call failed with status: ${response.statusCode}');
        throw Exception(
          'Failed to fetch user details. Status code: ${response.statusCode}',
        );
      }
    } catch (e) {
      Logger.logError('Error fetching user details: $e');
      throw Exception(
        'An error occurred while fetching user details. Please try again.',
      );
    }
  }

  // updated user profile
  @override
  Future<UpdatedUserModel> updateUserProfile(
    String token,
    Map<String, dynamic> updatedData,
  ) async {
    Logger.log('Updating user profile with token: $token');
    Logger.log('Updated Data: $updatedData');
    debugPrint('Updated Data: $updatedData');
    try {
      final response = await _api.callApi(
        apiTypes: ApiTypes.put,
        url: AppConstant.updateProfile,
        token: token,
        data: updatedData,
      );

      Logger.log('API Response: ${response.response!.data}');

      if (response.statusCode == 200) {
        final responseData = response.response!.data;
        Logger.log('Response Data User Details: $responseData');

        // Since the response is direct user data (not wrapped in success field)
        // Parse user data directly from responseData
        final userData = UpdatedUserModel.fromJson(responseData);

        Logger.log('User details fetched successfully: ${userData.data?.doc}');
        return userData;
      } else {
        Logger.logError('API call failed with status: ${response.statusCode}');
        throw Exception(
          'Failed to fetch user details. Status code: ${response.statusCode}',
        );
      }
    } catch (e) {
      Logger.logError('Error fetching user details: $e');
      throw Exception(
        'An error occurred while fetching user details. Please try again.',
      );
    }
  }

  // @override
  Future<void> logout() async {
    Logger.log('Starting logout process');
  }
  //     //     .collection(vendorCredentialsCollection)
  //     //     .where('userName', isEqualTo: username.trim())
  //     //     .limit(1)
  //     //     .get();

  //     // // Check if username exists in credentials
  //     // if (credentialQuery.docs.isEmpty) {
  //     //   Logger.logError('Username not found in vendor_credential: $username');
  //     //   return LoginResult.failure('Invalid username. User not found.');
  //     // }

  //     // final credentialDoc = credentialQuery.docs.first;
  //     // final credentialData = credentialDoc.data();

  //     // Logger.log('Vendor credential found with ID: ${credentialDoc.id}');

  //     // // Step 2: Verify password
  //     // final storedPassword = credentialData['password'] as String?;
  //     // if (storedPassword == null || storedPassword != password) {
  //     //   Logger.logError('Password mismatch for username: $username');
  //     //   return LoginResult.failure('Invalid password. Please try again.');
  //     // }

  //     // Logger.log('Password verified successfully');

  //     // // Step 3: Check if vendor credential is active
  //     // final isActive = credentialData['isActive'] as bool? ?? false;
  //     // if (!isActive) {
  //     //   Logger.logError('Vendor credential is inactive: $username');
  //     //   return LoginResult.failure(
  //     //     'Your account is inactive. Please contact administrator.',
  //     //   );
  //     // }

  //     // Logger.log(
  //     //   'Vendor credential is active, proceeding to fetch vendor details',
  //     // );

  //     // // Step 4: Get vendor details from vendors collection using the same username
  //     // final vendorQuery = await _firestore
  //     //     .collection(vendorsCollection)
  //     //     .where('userName', isEqualTo: username.toLowerCase().trim())
  //     //     .limit(1)
  //     //     .get();

  //     // if (vendorQuery.docs.isEmpty) {
  //     //   Logger.logError(
  //     //     'Vendor details not found in vendors collection: $username',
  //     //   );
  //     //   return LoginResult.failure(
  //     //     'Vendor profile not found. Please contact administrator.',
  //     //   );
  //     // }

  //     // final vendorDoc = vendorQuery.docs.first;
  //     // final vendorData = vendorDoc.data();

  //     // Logger.log('Vendor details found with ID: ${vendorDoc.id}');

  //     // // Step 5: Generate service token
  //     // final serviceToken = _generateServiceToken(vendorDoc.id, username);

  //     // // Step 6: Create UserData object (only username and serviceToken)
  //     // final userData = UserData(username: username, serviceToken: serviceToken);

  //     // Logger.log('UserData created: ${userData.toJson()}');

  //     // // Step 7: Create Vendor object from Firestore data
  //     // final vendor = Vendor.fromJson({
  //     //   'uid': vendorDoc.id,
  //     //   'userName': vendorData['userName'],
  //     //   'fullName': vendorData['fullName'],
  //     //   'profilePhotoUrl': vendorData['profilePhotoUrl'],
  //     //   'contactNumber': vendorData['contactNumber'],
  //     //   'email': vendorData['email'],
  //     //   'location': vendorData['location'],
  //     //   'monument': vendorData['monument'],
  //     //   'serviceType': vendorData['serviceType'],
  //     //   'bookedSlot': vendorData['bookedSlot'],
  //     //   'languagesSpoken': vendorData['languagesSpoken'],
  //     //   'experienceYears': vendorData['experienceYears'],
  //     //   'aboutMe': vendorData['aboutMe'],
  //     //   'asiLicenseNumber': vendorData['asiLicenseNumber'],
  //     //   'panNumber': vendorData['panNumber'],
  //     //   'gstNumber': vendorData['gstNumber'],
  //     //   'kycDetails': vendorData['kycDetails'],
  //     //   'serviceDetails': vendorData['serviceDetails'],
  //     //   'ratings': vendorData['ratings'],
  //     //   'createdAt': vendorData['createdAt'],
  //     //   'updatedAt': vendorData['updatedAt'],
  //     // });

  //     // Logger.log('Vendor object created: ${vendor.toJson()}');

  //     // Logger.log('UserData and Vendor objects created successfully');

  //     // // Step 8: Save both models to local storage
  //     // // await _localStorageService.writeUserData(userData: userData);
  //     // // await _localStorageService.writeVendorData(vendorData: vendor);

  //     // Logger.log(
  //     //   'UserData (username & serviceToken) and Vendor (all details) saved to local storage',
  //     // );

  //     // // Step 9: Update credential document with service token and login information
  //     // await credentialDoc.reference.update({
  //     //   'serviceToken': serviceToken,
  //     //   'updatedAt': DateTime.now().toUtc().toIso8601String(),
  //     // });

  //     // // Step 10: Update vendor document with service token and last login
  //     // await vendorDoc.reference.update({
  //     //   'updatedAt': DateTime.now().toUtc().toIso8601String(),
  //     // });

  //     // Logger.log('Service token updated in both Firestore collections');

  //     // return LoginResult.success(userData, vendor);
  //     return LoginResult.failure('Login functionality is currently disabled.');
  //   } on FirebaseException catch (e) {
  //     Logger.logError('Firebase error during login: ${e.code} - ${e.message}');

  //     switch (e.code) {
  //       case 'unavailable':
  //       case 'deadline-exceeded':
  //         return LoginResult.failure(
  //           'Network connection error. Please check your internet and try again.',
  //         );
  //       case 'permission-denied':
  //         return LoginResult.failure('Access denied. Please contact support.');
  //       case 'resource-exhausted':
  //         return LoginResult.failure(
  //           'Service temporarily busy. Please try again in a moment.',
  //         );
  //       default:
  //         return LoginResult.failure('Connection error. Please try again.');
  //     }
  //   } catch (e, stack) {
  //     Logger.logError('Unexpected error during login: $e');
  //     Logger.logError('Stack trace: $stack');
  //     return LoginResult.failure('Login failed. Please try again.');
  //   }
  // }

  // @override
  // Future<void> logout() async{
  //   Logger.log('Starting logout process');
  // }

  // // @override
  // // Future<void> logout() async {
  // //   try {
  // //     Logger.log('Starting logout process');

  // //     // Get current user data from local storage
  // //     final userData = await _localStorageService.readUserData();

  // //     if (userData != null && userData.username.isNotEmpty) {
  // //       Logger.log('Logging out user: ${userData.username}');

  // //       // Get vendor details to get the vendor ID
  // //       final vendor = await _localStorageService.readVendorData();

  // //       if (vendor != null && vendor.uid != null) {
  // //         // Find credential document by username
  // //         final credentialQuery = await _firestore
  // //             .collection(vendorCredentialsCollection)
  // //             .where(
  // //               'username',
  // //               isEqualTo: userData.username.toLowerCase().trim(),
  // //             )
  // //             .limit(1)
  // //             .get();

  // //         if (credentialQuery.docs.isNotEmpty) {
  // //           final credentialDoc = credentialQuery.docs.first;

  // //           // Clear service token from credential document
  // //           await credentialDoc.reference.update({
  // //             'serviceToken': null,
  // //             'updatedAt': DateTime.now().toUtc().toIso8601String(),
  // //           });
  // //         }

  // //         // Clear service token from vendor document
  // //         await _firestore
  // //             .collection(vendorsCollection)
  // //             .doc(vendor.uid)
  // //             .update({
  // //               'updatedAt': DateTime.now().toUtc().toIso8601String(),
  // //             });

  // //         Logger.log(
  // //           'Service token cleared from both collections for username: ${userData.username}',
  // //         );
  // //       }
  // //     }

  // //     // Clear both models from local storage
  // //     await _localStorageService.clearUserServiceToken(); // Clears UserData
  // //     await _localStorageService.clearVendorData(); // Clears Vendor
  // //     await _localStorageService.clearSecureStorage();

  // //     Logger.log('Both UserData and Vendor cleared from local storage');
  // //   } catch (e) {
  // //     Logger.logError('Logout error: $e');

  // //     // Even if Firestore update fails, still clear local storage
  // //     try {
  // //       await _localStorageService.clearUserServiceToken();
  // //       await _localStorageService.clearVendorData();
  // //       await _localStorageService.clearSecureStorage();
  // //       Logger.log('Local storage cleared despite Firestore error');
  // //     } catch (localError) {
  // //       Logger.logError('Failed to clear local storage: $localError');
  // //     }
  // //   }
  // // }

  // // Helper method to generate service token
  // // String _generateServiceToken(String vendorId, String username) {
  // //   final timestamp = DateTime.now().toUtc().toIso8601String();
  // //   final randomData = _generateRandomString(16);
  // //   final tokenData = '$vendorId:$username:$timestamp:$randomData';
  // //   final bytes = utf8.encode(tokenData);
  // //   return base64.encode(bytes);
  // // }

  // // Helper method to generate random string
  // // String _generateRandomString(int length) {
  // //   const chars =
  // //       'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  // //   final random = DateTime.now().toUtc().toIso8601String().hashCode % chars.length;
  // //   return List.generate(
  // //     length,
  // //     (index) => chars[(random + index) % chars.length],
  // //   ).join();
  // // }
}
