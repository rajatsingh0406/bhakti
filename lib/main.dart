import 'package:bhakti_bhav/src/app.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/helper/device_model.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  // await initializeLocalStorage();
  runApp(const MyApp());
  await setupDevice();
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
