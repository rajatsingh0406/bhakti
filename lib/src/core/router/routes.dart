import 'package:bhakti_bhav/src/presentation/calendar/calendar_detail_screen.dart';
import 'package:bhakti_bhav/src/presentation/calendar/calendar_screen.dart';
import 'package:bhakti_bhav/src/presentation/home/home_screen.dart';
import 'package:bhakti_bhav/src/presentation/japmala/japmala_detail_screen.dart';
import 'package:bhakti_bhav/src/presentation/japmala/japmala_screen.dart';
import 'package:bhakti_bhav/src/presentation/login/login_screen.dart';
import 'package:bhakti_bhav/src/presentation/login/otp_screen.dart';
import 'package:bhakti_bhav/src/presentation/profile/profile_screen.dart';
import 'package:bhakti_bhav/src/presentation/rasifal/rasifal_screen.dart';
import 'package:bhakti_bhav/src/presentation/splash/splash_screen.dart';
import 'package:bhakti_bhav/src/presentation/subscription/subscription_screen.dart';
import 'package:bhakti_bhav/src/presentation/vrat/vrat_detail_screen.dart';
import 'package:bhakti_bhav/src/presentation/vrat/vrat_screen.dart';
import 'package:bhakti_bhav/src/presentation/wallpaper/wallpaper_detail_screen.dart';
import 'package:bhakti_bhav/src/presentation/wallpaper/wallpaper_screen.dart';
import 'package:get/get.dart';

mixin Routes {
  static const defaultTransition = Transition.cupertino;

  // get started

  static const String initial = '/';
  static const String login = '/login';
  static const String otp = '/otp';
  static const String home = '/home';
  static const String vrat = '/vrat';
  static const String vratDetail = '/vratDetail';
  static const String japmala = '/japmala';
  static const String japmalaDetail = '/japmalaDetail';
  static const String rashifal = '/rashifal';
  static const String calendar = '/calendar';
  static const String calendarDetail = '/calendarDetail';
  static const String wallpaper = '/wallpaper';
  static const String wallpaperDetail = '/wallpaperDetail';
  static const String profile = '/profile';
  static const String subscriptionScreen = '/subscriptionScreen';

  static List<GetPage<dynamic>> pages = [
    GetPage(name: initial, page: () => const SplashScreen()),
    GetPage(name: login, page: () => const LoginScreen()),
    GetPage(name: otp, page: () => const OtpScreen()),
    GetPage(name: home, page: () => const HomeScreen()),
    GetPage(name: vrat, page: () => const VratScreen()),
    GetPage(
      name: vratDetail,
      page: () {
        final args = Get.arguments as Map<String, dynamic>;
        return VratDetailScreen(vrat: args['page']);
      },
    ),
    GetPage(name: japmala, page: () => const JapmalaScreen()),
    GetPage(
      name: japmalaDetail,
      page: () {
        final args = Get.arguments as Map<String, dynamic>;
        return JapmalaDetailScreen(japMala: args['page']);
      },
    ),
    GetPage(name: rashifal, page: () => const RasifalScreen()),
    GetPage(name: calendar, page: () => const CalendarScreen()),
    GetPage(
      name: calendarDetail,
      page: () {
        final args = Get.arguments as Map<String, dynamic>;
        return CalendarDetailScreen(panchang: args['panchang']);
      },
    ),

    GetPage(name: wallpaper, page: () => const WallpaperScreen()),

    // GetPage(name: wallpaperDetail, page: () => const WallpaperDetailScreen()),
    GetPage(
      name: wallpaperDetail,
      page: () {
        final args = Get.arguments as Map<String, dynamic>;
        return WallpaperDetailScreen(wallpaperModel: args['wallpaperModel']);
      },
    ),
    GetPage(name: profile, page: () => const ProfileScreen()),
    GetPage(name: subscriptionScreen, page: () => const SubscriptionScreen()),
  ];
}
