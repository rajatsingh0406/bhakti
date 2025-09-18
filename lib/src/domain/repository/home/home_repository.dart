import 'package:bhakti_bhav/src/data/model/home/feature_category_model.dart';
import 'package:bhakti_bhav/src/data/model/home/jaap_mala_model.dart';
import 'package:bhakti_bhav/src/data/model/home/panchang_calendar_model.dart';
import 'package:bhakti_bhav/src/data/model/home/rasifal_model.dart';
import 'package:bhakti_bhav/src/data/model/home/thought_model.dart';
import 'package:bhakti_bhav/src/data/model/home/vrat_model.dart';
import 'package:bhakti_bhav/src/data/model/home/wallpaper_model.dart';

abstract class HomeRepository {
  // Define your repository methods here
  Stream<List<FeatureCategoryModel>> fetchFeatureCategory();
  Stream<List<PanchangCalendarModel>> fetchPanchangCalendar();
  Stream<List<ThoughtModel>> fetchThoughts();
  Stream<List<VratModel>> fetchVratData();
  Stream<List<RashifalModel>> fetchRashifalData();
  Stream<List<JapMala>> fetchJapMalaData();
  Stream<List<WallpaperModel>> fetchWallpaperData();
  Stream<List<WallpaperModel>> fetchWallpaperDataByName(String name);
}
