import 'package:bhakti_bhav/src/data/model/calendar/panchang_calendar_model.dart';
import 'package:bhakti_bhav/src/data/model/chalisa/chalisa_model..dart';
import 'package:bhakti_bhav/src/data/model/chalisa/single_chalisa_model.dart';
import 'package:bhakti_bhav/src/data/model/home/day_thought_model.dart';
import 'package:bhakti_bhav/src/data/model/home/feature_category_model.dart';
import 'package:bhakti_bhav/src/data/model/home/jaap_mala_model.dart';
import 'package:bhakti_bhav/src/data/model/home/rasifal_model.dart';
import 'package:bhakti_bhav/src/data/model/home/single_rasifal_model.dart';
import 'package:bhakti_bhav/src/data/model/home/single_wallpaper_model.dart';
import 'package:bhakti_bhav/src/data/model/home/thought_model.dart';
import 'package:bhakti_bhav/src/data/model/home/vrat_model.dart';
import 'package:bhakti_bhav/src/data/model/home/wallpaper_category_model.dart';
import 'package:bhakti_bhav/src/data/model/home/wallpaper_model.dart';
import 'package:bhakti_bhav/src/data/model/katha/katha_category_model.dart';
import 'package:bhakti_bhav/src/data/model/katha/katha_model.dart';
import 'package:bhakti_bhav/src/data/model/katha/single_katha_model.dart';
import 'package:bhakti_bhav/src/data/model/mantra/mantra_model.dart';
import 'package:bhakti_bhav/src/data/model/mantra/single_mantra_model.dart';
import 'package:bhakti_bhav/src/data/model/panchang/daily_panchang_model.dart';
import 'package:bhakti_bhav/src/data/model/puja/puja_model.dart';
import 'package:bhakti_bhav/src/data/model/puja/single_puja_model.dart';
import 'package:bhakti_bhav/src/domain/repository/home/home_repository.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeController extends GetxController {
  static HomeController get to => Get.find();
  final HomeRepository _homeRepository;

  HomeController(this._homeRepository);

  RxString selectedCategory = 'All'.obs;
  Rx<WallpaperModel?> wallpapers = Rx<WallpaperModel?>(null);
  RxBool isSubscribed = false.obs;
  RxBool isLoggedIn = false.obs;

  void changeCategory(String category) {
    selectedCategory.value = category;
    _loadWallpapers(); // 👈 reload whenever category changes
  }

  void updateWallpaperCategory(String category) {
    selectedCategory.value = category;
  }

  Future<WallpaperModel?> getWallpapersByCategory() async {
    switch (selectedCategory.value) {
      case 'All':
        return await fetchWallpaperData();
      case 'Shiv Ji':
        return await fetchWallpaperDataByName('shiva');
      case 'Lakshmi':
        return await fetchWallpaperDataByName('lakshmi');
      case 'Hanuman':
        return await fetchWallpaperDataByName('hanuman');
      case 'Ganesh Ji 101':
        return await fetchWallpaperDataByName('ganesh');
      default:
        return await fetchWallpaperData();
    }
  }

  @override
  void onInit() {
    super.onInit();
    _loadWallpapers(); // 👈 load initially
  }

  void _loadWallpapers() {
    Future<WallpaperModel?> future = fetchWallpaperData();
    // selectedCategory.value == 'All'
    //     ? fetchWallpaperData()
    //     : fetchWallpaperDataByName(selectedCategory.value);

    future.then((data) {
      wallpapers.value = data;
    });
  }

  Stream<List<FeatureCategoryModel>> fetchFeatureCategory() {
    return _homeRepository.fetchFeatureCategory();
  }

  // Stream<List<panchang.PanchangCalendarModel>> fetchPanchangCalendar() {
  //   return _homeRepository.fetchPanchangCalendar();
  // }

  Future<PanchangCalendarModel> fetchPanchangCalendarData() {
    return _homeRepository.fetchPanchangCalendarData();
  }

  Stream<List<ThoughtModel>> fetchThoughts() {
    return _homeRepository.fetchThoughts();
  }

  Future<DayThoughtModel?> fetchDayThoughtData() {
    return _homeRepository.fetchDayThoughtData();
  }

  Stream<List<VratModel>> fetchVratData() {
    return _homeRepository.fetchVratData();
  }

  Future<RashifalModel?> fetchRashifalData() {
    return _homeRepository.fetchRashifalData();
  }

  Future<SingleRasifalModel?> fetchSingleRasifalData(String rasifalId) {
    return _homeRepository.fetchSingleRasifalData(rasifalId);
  }

  Future<JapMalaModel> fetchJapMalaData() {
    return _homeRepository.fetchJapMalaData();
  }

  Future<WallpaperModel?> fetchWallpaperData() {
    return _homeRepository.fetchWallpaperData();
  }

  Future<WallpaperCategoryModel?> fetchWallpaperCategoryData() {
    return _homeRepository.fetchWallpaperCategoryData();
  }

  Future<WallpaperModel?> fetchWallpaperDataByName(String name) {
    return _homeRepository.fetchWallpaperDataByName(name);
  }

  // Future  <List<WallpaperModel>> fetchWallpaperDataByName(String name) {
  //   return _homeRepository.fetchWallpaperDataByName(name);
  // }
  Future<SingleWallpaperModel?> fetchSingleWallpaperData(String wallpaperId) {
    return _homeRepository.fetchSingleWallpaperData(wallpaperId);
  }

  Future<DailyPanchangModel?> fetchDailyPanchangData() {
    return _homeRepository.fetchDailyPanchangData();
  }

  Future<KathaCategoryModel?> fetchKathaCategoryData() {
    return _homeRepository.fetchKathaCategoryData();
  }

  Future<KathaModel?> fetchKathaData() {
    return _homeRepository.fetchKathaData();
  }

  Future<SingleKathaModel?> fetchSingleKathaData(String kathaId) {
    return _homeRepository.fetchSingleKathaData(kathaId);
  }

  Future<ChalisaModel?> fetchChalisaData() {
    return _homeRepository.fetchChalisaData();
  }

  Future<SingleChalisaModel?> fetchSingleChalisaData(String chalisaId) {
    return _homeRepository.fetchSingleChalisaData(chalisaId);
  }

  Future<MantraModel?> fetchMantraData() {
    return _homeRepository.fetchMantraData();
  }

  Future<SingleMantraModel?> fetchSingleMantraData(String mantraId) {
    return _homeRepository.fetchSingleMantraData(mantraId);
  }

  // Future<bool> checkSubscription() async {
  //   try {
  //     // Example: read a subscriptions collection in Firestore by uid
  //     // final uid = FirebaseAuth.instance.currentUser?.uid;
  //     // if (uid == null) return false;

  //     // final doc = await FirebaseFirestore.instance
  //     //     .collection('users')
  //     //     .doc(uid)
  //     //     .get();

  //     // final data = doc.data();
  //     // final bool subscribed = data?['isSubscribed'] == true;
  //     final bool subscribed = true; // Mocked as true for example
  //     isSubscribed.value = subscribed;
  //     return subscribed;
  //   } catch (_) {
  //     return isSubscribed.value;
  //   }
  // }

  // Future<bool> checkSubscription() async {
  //   try {
  //     final prefs = await SharedPreferences.getInstance();
  //     final subscribed = prefs.getBool('isSubscribed') ?? false;
  //     isSubscribed.value = subscribed;
  //     return subscribed;
  //   } catch (_) {
  //     return isSubscribed.value;
  //   }
  // }

  // // Helpers to set flags (call from login/subscription flows for demo)
  // Future<void> setLoggedIn(bool value) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.setBool('isLoggedIn', value);
  // }

  // Future<void> setSubscribed(bool value) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.setBool('isSubscribed', value);
  //   isSubscribed.value = value;
  // }

  // Future<void> getSubscribedStatus() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   isSubscribed.value = prefs.getBool('isSubscribed') ?? false;
  // }

  Future<bool> checkSubscription() async {
    final prefs = await SharedPreferences.getInstance();
    final subscribed = prefs.getBool('isSubscribed') ?? false;
    isSubscribed.value = subscribed;
    return subscribed;
  }

  Future<bool> checkLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    final logged = prefs.getBool('isLoggedIn') ?? false;
    isLoggedIn.value = logged;
    return logged;
  }

  Future<void> setLoggedIn(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', value);
    isLoggedIn.value = value;
  }

  Future<void> setSubscribed(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isSubscribed', value);
    isSubscribed.value = value;
  }

  Future<List<PujaModel>?> fetchPujaData() {
    return _homeRepository.fetchPujaData();
  }
  Future<SinglePujaModel?> fetchSinglePujaData(String pujaId) {
    return _homeRepository.fetchSinglePujaData(pujaId);
  }
}
