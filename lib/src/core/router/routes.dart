import 'package:bhakti_bhav/src/presentation/arti/arti_detail_screen.dart';
import 'package:bhakti_bhav/src/presentation/arti/arti_screen.dart';
import 'package:bhakti_bhav/src/presentation/calendar/calendar_detail_screen.dart';
import 'package:bhakti_bhav/src/presentation/calendar/calendar_screen.dart';
import 'package:bhakti_bhav/src/presentation/chalisa/chalisa_detail_screen.dart';
import 'package:bhakti_bhav/src/presentation/chalisa/chalisa_screen.dart';
import 'package:bhakti_bhav/src/presentation/home/home_screen.dart';
import 'package:bhakti_bhav/src/presentation/japmala/japmala_detail_screen.dart';
import 'package:bhakti_bhav/src/presentation/japmala/japmala_screen.dart';
import 'package:bhakti_bhav/src/presentation/login/login_screen.dart';
import 'package:bhakti_bhav/src/presentation/login/otp_screen.dart';
import 'package:bhakti_bhav/src/presentation/mantra/mantra_details_screen.dart';
import 'package:bhakti_bhav/src/presentation/mantra/mantra_screen.dart';
import 'package:bhakti_bhav/src/presentation/profile/edit_profile_screen.dart';
import 'package:bhakti_bhav/src/presentation/profile/profile_screen.dart';
import 'package:bhakti_bhav/src/presentation/puja/puja_detail_screen.dart';
import 'package:bhakti_bhav/src/presentation/puja/puja_screen.dart';
import 'package:bhakti_bhav/src/presentation/rasifal/rasifal_screen.dart';
import 'package:bhakti_bhav/src/presentation/setting/setting_screen.dart';
import 'package:bhakti_bhav/src/presentation/splash/splash_screen.dart';
import 'package:bhakti_bhav/src/presentation/subscription/subscription_screen.dart';
import 'package:bhakti_bhav/src/presentation/vrat/katha_category_detail_screen.dart';
import 'package:bhakti_bhav/src/presentation/vrat/katha_category_screen.dart';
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
  static const String kathaCategory = '/kathaCategory';
  static const String kathaCategoryDetail = '/kathaCategoryDetail';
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
  static const String setting = '/setting';
  static const String mantra = '/mantra';
  static const String mantraDetail = '/mantraDetail';
  static const String chalisa = '/chalisa';
  static const String chalisaDetail = '/chalisaDetail';
  static const String arti = '/arti';
  static const String singleArti = '/singleArti';
  static const String puja = '/puja';
  static const String pujaDetail = '/pujaDetail';
  static const String editProfile = '/editProfile';

  static List<GetPage<dynamic>> pages = [
    GetPage(name: initial, page: () => const SplashScreen()),
    GetPage(name: login, page: () => const LoginScreen()),
    GetPage(name: otp, page: () => const OtpScreen()),
    GetPage(name: home, page: () => const HomeScreen()),
    GetPage(name: kathaCategory, page: () => const KathaCategoryScreen()),
    GetPage(
      name: kathaCategoryDetail,
      page: () {
        final args = Get.arguments as Map<String, dynamic>;
        return KathaCategoryDetailScreen(
          kathaModel: args['page'],
          titleHindi: args['titleHindi'],
          titleEnglish: args['titleEnglish'],
        );
      },
    ),
    GetPage(name: vrat, page: () => const VratScreen()),
    GetPage(
      name: vratDetail,
      page: () {
        final args = Get.arguments as Map<String, dynamic>;
        return VratDetailScreen(kathaId: args['page']);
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
        return WallpaperDetailScreen(wallpaperId: args['wallpaperId']);
      },
    ),
    GetPage(name: profile, page: () => const ProfileScreen()),
    // GetPage(name: profile, page: () => const ProfileScreen()),
    GetPage(name: setting, page: () => const SettingScreen()),
    GetPage(name: subscriptionScreen, page: () => const SubscriptionScreen()),
    GetPage(name: setting, page: () => const SettingScreen()),

    GetPage(name: mantra, page: () => const MantraScreen()),
    GetPage(
      name: mantraDetail,
      page: () {
        final args = Get.arguments as Map<String, dynamic>;
        return MantraDetailsScreen(mantraId: args['page']);
      },
    ),
    GetPage(name: chalisa, page: () => const ChalisaScreen()),
    GetPage(
      name: chalisaDetail,
      page: () {
        final args = Get.arguments as Map<String, dynamic>;
        return ChalisaDetailScreen(chalisaId: args['page']);
      },
    ),
    GetPage(
      name: Routes.arti,
      page: () {
        return ArtiScreen();
      },
    ),
    GetPage(
      name: Routes.singleArti,
      page: () {
        final args = Get.arguments as Map<String, dynamic>;
        return ArtiDetailScreen(artiId: args['page']);
      },
    ),
    GetPage(name: puja, page: () => const PujaScreen()),
    GetPage(
  name: pujaDetail,
  page: () {
    final args = Get.arguments as Map<String, dynamic>? ?? {};
    return PujaDetailScreen(
      pujaId: args['pujaId'] as String? ?? '',
      pujaHindi: args['pujaHindi'] as String? ?? '',
      pujaEnglish: args['pujaEnglish'] as String? ?? '',
    );
  },
),
GetPage(name: editProfile, page: () => const EditProfileScreen()),
  ];
}
