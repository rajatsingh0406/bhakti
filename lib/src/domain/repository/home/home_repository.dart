import 'package:bhakti_bhav/src/data/model/arti/arti_model.dart';
import 'package:bhakti_bhav/src/data/model/arti/single_arti_model.dart';
import 'package:bhakti_bhav/src/data/model/calendar/panchang_calendar_model.dart';
import 'package:bhakti_bhav/src/data/model/chalisa/chalisa_model..dart';
import 'package:bhakti_bhav/src/data/model/chalisa/single_chalisa_model.dart';
import 'package:bhakti_bhav/src/data/model/home/day_thought_model.dart';
import 'package:bhakti_bhav/src/data/model/home/feature_category_model.dart';
import 'package:bhakti_bhav/src/data/model/home/jaap_mala_model.dart';
import 'package:bhakti_bhav/src/data/model/home/panchang_calendar_model.dart'
    as panchang;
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

abstract class HomeRepository {
  // Define your repository methods here
  Stream<List<FeatureCategoryModel>> fetchFeatureCategory();
  Stream<List<panchang.PanchangCalendarModel>> fetchPanchangCalendar();
  Future<PanchangCalendarModel> fetchPanchangCalendarData();
  Stream<List<ThoughtModel>> fetchThoughts();
  Future<DayThoughtModel?> fetchDayThoughtData();
  Stream<List<VratModel>> fetchVratData();
  Future<RashifalModel?> fetchRashifalData();
  Future<SingleRasifalModel?> fetchSingleRasifalData(String rasifalId);
  Future<JapMalaModel> fetchJapMalaData();
  Future<WallpaperModel?> fetchWallpaperData();
  Future<WallpaperCategoryModel?> fetchWallpaperCategoryData();
  Future<SingleWallpaperModel?> fetchSingleWallpaperData(String wallpaperId);
  Future<WallpaperModel?> fetchWallpaperDataByName(String name);
  // Stream<List<WallpaperModel>> fetchWallpaperDataByName(String name);
  Future<DailyPanchangModel?> fetchDailyPanchangData();
  Future<KathaCategoryModel?> fetchKathaCategoryData();
  Future<KathaModel?> fetchKathaData();
  Future<SingleKathaModel?> fetchSingleKathaData(String kathaId);
  Future<ChalisaModel?> fetchChalisaData();
  Future<SingleChalisaModel?> fetchSingleChalisaData(String chalisaId);
  Future<MantraModel?> fetchMantraData();
  Future<SingleMantraModel?> fetchSingleMantraData(String mantraId);
  Future<ArtiModel?> fetchArtiData();
  Future<SingleArtiModel?> fetchSingleArtiData(String artiId);
  Future<List<PujaModel>?> fetchPujaData();
  Future<SinglePujaModel?> fetchSinglePujaData(String pujaId);
}
