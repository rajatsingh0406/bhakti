// ignore_for_file: deprecated_member_use

import 'package:bhakti_bhav/l10n/app_localizations.dart';
import 'package:bhakti_bhav/src/core/router/routes.dart';
import 'package:bhakti_bhav/src/presentation/core/utils/theme.dart';
import 'package:bhakti_bhav/src/presentation/core/widget/persistent_audio_player.dart';
import 'package:bhakti_bhav/src/service/binding/app_binding.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: ThemeMode.system,
          locale: const Locale('hi', 'IN'),
          fallbackLocale: const Locale('en', 'US'),
          initialBinding: AppBinding(),
          initialRoute: Routes.initial,
          getPages: Routes.pages,
          defaultTransition: Transition.cupertino,
          transitionDuration: const Duration(milliseconds: 500),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          // home: Obx(() => controller.isUserLoggedIn.value
          //     ? const AuthenticationDialog(alreadyAuthenticated: false)
          //     : const LoginScreen()),
          // builder: (context, child) {
          //   final mediaQueryData = MediaQuery.of(context);
          //   final scale = mediaQueryData.textScaleFactor.clamp(1.0, 1.2);
          //   return MediaQuery(
          //     data: MediaQuery.of(context).copyWith(textScaleFactor: scale),
          //     child: child!,
          //   );
          // },
          builder: (context, child) {
            return Scaffold(
              body: child,
              bottomNavigationBar: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  PersistentAudioPlayer(), // ✅ Shows on ALL screens
                  // Your existing bottom nav bar if any
                ],
              ),
            );
          },
          scrollBehavior: ScrollConfiguration.of(
            context,
          ).copyWith(physics: const BouncingScrollPhysics()),
        );
      },
    );
  }
}
