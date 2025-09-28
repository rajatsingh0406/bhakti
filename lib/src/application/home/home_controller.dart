import 'package:bhakti_bhav/src/data/model/home/feature_category_model.dart';
import 'package:bhakti_bhav/src/data/model/home/jaap_mala_model.dart';
import 'package:bhakti_bhav/src/data/model/home/panchang_calendar_model.dart';
import 'package:bhakti_bhav/src/data/model/home/rasifal_model.dart';
import 'package:bhakti_bhav/src/data/model/home/thought_model.dart';
import 'package:bhakti_bhav/src/data/model/home/vrat_model.dart';
import 'package:bhakti_bhav/src/data/model/home/wallpaper_model.dart';
import 'package:bhakti_bhav/src/domain/repository/home/home_repository.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeController extends GetxController {
  static HomeController get to => Get.find();
  final HomeRepository _homeRepository;

  HomeController(this._homeRepository);

  RxString selectedCategory = 'All'.obs;
  RxList<WallpaperModel> wallpapers = <WallpaperModel>[].obs;
  RxBool isSubscribed = false.obs;
  RxBool isLoggedIn = false.obs;

  void changeCategory(String category) {
    selectedCategory.value = category;
    _loadWallpapers(); // 👈 reload whenever category changes
  }

  @override
  void onInit() {
    super.onInit();
    _loadWallpapers(); // 👈 load initially
  }

  void _loadWallpapers() {
    Stream<List<WallpaperModel>> stream = selectedCategory.value == 'All'
        ? fetchWallpaperData()
        : fetchWallpaperDataByName(selectedCategory.value);

    stream.listen((data) {
      wallpapers.value = data;
    });
  }

  Stream<List<FeatureCategoryModel>> fetchFeatureCategory() {
    return _homeRepository.fetchFeatureCategory();
  }

  Stream<List<PanchangCalendarModel>> fetchPanchangCalendar() {
    return _homeRepository.fetchPanchangCalendar();
  }

  Stream<List<ThoughtModel>> fetchThoughts() {
    return _homeRepository.fetchThoughts();
  }

  Stream<List<VratModel>> fetchVratData() {
    return _homeRepository.fetchVratData();
  }

  Stream<List<RashifalModel>> fetchRashifalData() {
    return _homeRepository.fetchRashifalData();
  }

  Stream<List<JapMala>> fetchJapMalaData() {
    return _homeRepository.fetchJapMalaData();
  }

  Stream<List<WallpaperModel>> fetchWallpaperData() {
    return _homeRepository.fetchWallpaperData();
  }

  Stream<List<WallpaperModel>> fetchWallpaperDataByName(String name) {
    return _homeRepository.fetchWallpaperDataByName(name);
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
}
