// import 'package:bhakti_bhav/src/core/router/app_router.dart';
// import 'package:bhakti_bhav/src/core/router/routes.dart';
// import 'package:bhakti_bhav/src/data/model/user/user_data.dart';
// import 'package:bhakti_bhav/src/data/model/user/vendor_model.dart';
// import 'package:bhakti_bhav/src/domain/use_cases/authentication.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// enum OnGoingAuthenticationProgress {
//   none,
//   inProgress,
//   completed,
//   failure,
//   serverTimeOut,
//   somethingWentWrong,
//   noInternetConnection,
// }

// class AuthController extends GetxController {
//   final AuthenticationUseCase _authUseCase;

//   AuthController(this._authUseCase);

//   final TextEditingController usernameEditingController =
//       TextEditingController();
//   final TextEditingController passwordEditingController =
//       TextEditingController();

//   RxBool isErrorOnUsernameField = false.obs;
//   RxBool isErrorOnPasswordField = false.obs;
//   RxBool isErrorOnWorkspaceUrlField = false.obs;

//   RxString errorOnWorkspaceUrlMessage = ''.obs;
//   RxString loginErrorMessage = ''.obs; // Add this for login error messages

//   RxBool isPasswordVisible = false.obs;
//   RxBool isLoading = false.obs;

//   //currently this is based on stored serviceToken
//   //if the serviceToken is present in local db -> user logged in
//   //if the serviceToken is not present in local db -> user logged out
//   RxBool isUserLoggedIn = false.obs;

//   UserData? userData;
//   Vendor? vendor; // Add vendor data

//   @override
//   Future<void> onInit() async {
//     super.onInit();
//   }

//   Future<void> login() async {
//     try {
//       isLoading.value = true;
//       loginErrorMessage.value = ''; // Clear previous error messages

//       final username = usernameEditingController.text.trim();
//       final password = passwordEditingController.text.trim();

//       // Validate credentials first
//       if (!validateLoginCredentials(username, password)) {
//         return;
//       }

//       // Call authentication use case and get the result
//       final result = await _authUseCase.login(username, password);

//       // Check if login was successful
//       if (result.isSuccess) {
//         // Login successful - save data and navigate
//         userData = result.userData;
//         vendor = result.vendor;

//         // Update login status
//         await checkIfUserLoggedIn();

//         // Navigate to home screen
//         AppRouter.pushNamed(Routes.home);

//         // Show success message
//         Get.snackbar(
//           'Success',
//           'Welcome back, ${vendor?.fullName ?? vendor?.userName ?? 'User'}!',
//           backgroundColor: Colors.green,
//           colorText: Colors.white,
//           snackPosition: SnackPosition.TOP,
//           duration: const Duration(seconds: 3),
//         );
//       } else {
//         // Login failed - show error message
//         loginErrorMessage.value =
//             result.errorMessage ?? 'Login failed. Please try again.';

//         // Show error snackbar
//         Get.snackbar(
//           'Login Failed',
//           result.errorMessage ?? 'Invalid credentials. Please try again.',
//           backgroundColor: Colors.red,
//           colorText: Colors.white,
//           snackPosition: SnackPosition.TOP,
//           duration: const Duration(seconds: 4),
//         );

//         // Set field errors based on error message
//         if (result.errorMessage?.toLowerCase().contains('username') == true) {
//           isErrorOnUsernameField.value = true;
//         }
//         if (result.errorMessage?.toLowerCase().contains('password') == true) {
//           isErrorOnPasswordField.value = true;
//         }
//       }
//     } catch (e) {
//       // Handle unexpected errors
//       loginErrorMessage.value = 'Something went wrong. Please try again.';

//       Get.snackbar(
//         'Error',
//         'Something went wrong. Please check your internet connection and try again.',
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//         snackPosition: SnackPosition.TOP,
//         duration: const Duration(seconds: 4),
//       );

//       print('Login error: $e'); // For debugging
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   Future<void> logout() async {
//     try {
//       isLoading.value = true;

//       await _authUseCase.logout();

//       // Clear local data
//       // await _localStorageService.clearUserServiceToken();
//       // await _localStorageService.clearVendorData(); // Clear vendor data too

//       // Update login status
//       isUserLoggedIn.value = false;
//       userData = null;
//       vendor = null;

//       // Clear form
//       clearLoginForm();

//       // Navigate to login screen
//       // AppRouter.pushNamed(Routes.login);
//       AppRouter.replace(Routes.login);

//       // Show logout message
//       Get.snackbar(
//         'Logged Out',
//         'You have been successfully logged out.',
//         backgroundColor: Colors.blue,
//         colorText: Colors.white,
//         snackPosition: SnackPosition.TOP,
//         duration: const Duration(seconds: 2),
//       );
//     } catch (e) {
//       // Handle logout error
//       Get.snackbar(
//         'Error',
//         'Error during logout. Please try again.',
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//         snackPosition: SnackPosition.TOP,
//       );
//       print('Logout error: $e'); // For debugging
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   Future<void> checkIfUserLoggedIn() async {
//     try {
//       // userData = await _localStorageService.readUserData();
//       // vendor = await _localStorageService.readVendorData(); // Also read vendor data



//       if (userData != null && userData!.serviceToken.isNotEmpty) {
//         isUserLoggedIn.value = true;
//       } else {
//         isUserLoggedIn.value = false;
//       }
//     } catch (e) {
//       // If there's an error, consider user as logged out
//       isUserLoggedIn.value = false;
//       userData = null;
//       vendor = null;
//     }
//   }

//   // Fixed navigation method - must check login status first
//   Future<void> navigateFromSplash() async {
//     // IMPORTANT: Check login status before navigating
//     await checkIfUserLoggedIn();

//     final isLoggedIn = isUserLoggedIn.value;

//     if (isLoggedIn) {
//       AppRouter.pushNamed(Routes.home);
//     } else {
//       AppRouter.pushNamed(Routes.login);
//     }
//   }

//   // Updated validation method with better error handling
//   bool validateLoginCredentials(String username, String password) {
//     bool isValid = true;

//     // Reset error states
//     isErrorOnUsernameField.value = false;
//     isErrorOnPasswordField.value = false;
//     loginErrorMessage.value = '';

//     // Validate username
//     if (username.isEmpty) {
//       isErrorOnUsernameField.value = true;
//       loginErrorMessage.value = 'Please enter your username';
//       isValid = false;
//     }

//     // Validate password
//     if (password.isEmpty) {
//       isErrorOnPasswordField.value = true;
//       loginErrorMessage.value = 'Please enter your password';
//       isValid = false;
//     } else if (password.length < 6) {
//       isErrorOnPasswordField.value = true;
//       loginErrorMessage.value = 'Password must be at least 6 characters';
//       isValid = false;
//     }

//     return isValid;
//   }

//   // Clear text controllers and reset error states
//   void clearLoginForm() {
//     usernameEditingController.clear();
//     passwordEditingController.clear();
//     isErrorOnUsernameField.value = false;
//     isErrorOnPasswordField.value = false;
//     loginErrorMessage.value = '';
//   }

//   // Method to clear error states when user starts typing
//   void clearFieldErrors() {
//     isErrorOnUsernameField.value = false;
//     isErrorOnPasswordField.value = false;
//     loginErrorMessage.value = '';
//   }
// }
