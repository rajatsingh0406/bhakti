class AppConstant {
  static const String baseUrl = 'https://api.bhaktibhav.app';

  // authentication

  static const String login = '$baseUrl/frontend/generate-otp';
  static const String generateOtp = '/frontend/generate-otp';
  static const String verifyOtp = '/frontend/verify-otp';
  static const String userDetails = '/frontend/profile';
  static const String updateProfile = '/frontend/profileUpdate';

  // firebase collection
  static const String serviceOrder = 'serviceOrder';
  static const String vendors = 'vendor';
  static const String featureCategory = 'featureCategory';
  static const String panchangCalendar = 'panchangCalendar';
  static const String vrat = 'vrat';
  static const String panchang = 'panchang';
  static const String rashifal = 'rashifal';
  static const String thought = 'thought';
  static const String japMala = 'japMala';
  // static const String wallpapers = 'wallpapers';

  // for api
  static const String apiPanchang = '/frontend/panchang-calendar';
  static const String dailyPanchang = '/frontend/daily-panchang';
  static const String apiJapMala = '/frontend/all-jaapmala';
  static const String apiMantra = '/frontend/all-mantras';
  static const String singleMantra = '/frontend/mantra/';
  static const String kathaCategory = '/frontend/CategoryKatha';
  static const String apiKatha = '/frontend/all-kathas';
  static const String singleKatha = '/frontend/katha/';
  static const String apiChalisa = '/frontend/all-chalisas';
  static const String singleChalisa = '/frontend/chalisa/';
  static const String apiRashifal = '/frontend/all-rashis';
  static const String singleRasifal = '/frontend/today';
  static const String arti = '/frontend/all-artis';
  static const String singleArti = '/frontend/arti/';

  static const String daythoughts = '/frontend/daythoughts';
  static const String wallpaper = '/frontend/wallpapers';
  static const String wallpaperCategory = '/frontend/wallpaper-Categories';
  static const String wallpaperByName = '/frontend/wallpapers-by-name/';
  static const String singleWallpaper = '/frontend/wallpaper/';
  static const String puja = '/frontend/puja-kare/';

}
