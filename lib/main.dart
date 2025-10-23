import 'dart:developer';

import 'package:app_links/app_links.dart';
import 'package:bhakti_bhav/src/app.dart';
import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/helper/device_model.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Store the initial deep link to process after app initialization
Uri? _initialLink;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  // Get the initial link before running the app
  final appLinks = AppLinks();
  _initialLink = await appLinks.getInitialLink();

  // Start the app
  runApp(const MyApp());
  await setupDevice();

  // Wait for the app to be fully initialized
  await Future.delayed(const Duration(seconds: 2));

  // Initialize deep linking after app is running
  initializeDeepLinking(appLinks);

  // Process the initial link if we have one
  if (_initialLink != null) {
    handleDeepLink(_initialLink!);
  }
}

void initializeDeepLinking(AppLinks appLinks) {
  // Handle app links while the app is running
  appLinks.uriLinkStream.listen((uri) {
    log('Received URI: $uri');
    handleDeepLink(uri);
  });
}

void handleDeepLink(Uri uri) async {
  try {
    // Wait for GetX to be ready just to be safe
    await Future.delayed(const Duration(milliseconds: 500));

    // Make sure we have a valid navigation context
    if (!Get.context!.mounted) {
      log('Navigation context not ready');
      return;
    }

    // Extract the path and parameters from the URI
    final pathSegments = uri.pathSegments;
    final params = uri.queryParameters;

    if (pathSegments.isEmpty) return;

    log('Processing deep link uri: ${uri.toString()}');
    log('Processing deep link pathSegments: ${pathSegments[0]}');

    // Handle different paths using GetX navigation
    switch (pathSegments[0]) {
      case 'vrat':
        if (pathSegments.length > 1) {
          await Get.offAllNamed(
            Routes.vratDetail,
            arguments: {'page': pathSegments[1]},
          );
        } else {
          await Get.offAllNamed(Routes.vrat);
        }
        break;
      case 'rashifal':
        await Get.offAllNamed(Routes.rashifal);
        break;
      case 'arti':
        await Get.offAllNamed(Routes.arti);
        break;
      default:
        await Get.offAllNamed(Routes.home);
    }
  } catch (e) {
    log('Deep link navigation error: $e');
  }
}

Future<void> setupDevice() async {
  await setupDeviceMode();
}

// Future<void> initializeLocalStorage() async {
//   await GetStorage.init();

//   //for secure storage
//   Get.put<LocalStorage>(
//     LocalStorageImpl(
//       secureStorage: const FlutterSecureStorage(),
//       getStorage: GetStorage(),
//     ),
//   );
//   final localStorageService = Get.put<LocalStorageService>(
//     LocalStorageService(Get.find<LocalStorage>()),
//     permanent: true,
//   );

//   //check for first run
//   if (await localStorageService.readIsFirstRun() ?? true) {
//     await localStorageService.clearSecureStorage();
//     await localStorageService.writeIsFirstRun();
//   }
// }
