import 'package:bhakti_bhav/src/data/model/home/feature_category_model.dart';
import 'package:bhakti_bhav/src/data/model/home/jaap_mala_model.dart';
import 'package:bhakti_bhav/src/data/model/home/panchang_calendar_model.dart';
import 'package:bhakti_bhav/src/data/model/home/rasifal_model.dart';
import 'package:bhakti_bhav/src/data/model/home/thought_model.dart';
import 'package:bhakti_bhav/src/data/model/home/vrat_model.dart';
import 'package:bhakti_bhav/src/data/model/home/wallpaper_model.dart';
import 'package:bhakti_bhav/src/domain/repository/home/home_repository.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  static HomeController get to => Get.find();
  final HomeRepository _homeRepository;

  HomeController(this._homeRepository);

  RxString selectedCategory = 'All'.obs;
  RxList<WallpaperModel> wallpapers = <WallpaperModel>[].obs;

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
}
