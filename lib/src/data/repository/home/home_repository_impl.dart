import 'package:bhakti_bhav/src/core/api/api_calling.dart';
import 'package:bhakti_bhav/src/core/api/app_constant.dart';
import 'package:bhakti_bhav/src/core/utils/enum.dart';
import 'package:bhakti_bhav/src/core/utils/logger.dart';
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
import 'package:bhakti_bhav/src/domain/repository/home/home_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class HomeRepositoryImpl implements HomeRepository {
  final ApiCalling _api;
  // Implement your repository methods here
  HomeRepositoryImpl(this._api);

  FirebaseFirestore fireStore = FirebaseFirestore.instance;

  @override
  Stream<List<FeatureCategoryModel>> fetchFeatureCategory() {
    return fireStore
        .collection(AppConstant.featureCategory)
        .orderBy("srNo")
        .snapshots()
        .map((snapshot) {
          final list = snapshot.docs.map((doc) {
            return FeatureCategoryModel.fromMap(doc.data());
          }).toList();
          return list; // Reverse the list before returning
        });
  }

  @override
  Stream<List<panchang.PanchangCalendarModel>> fetchPanchangCalendar() {
    return fireStore
        .collection(AppConstant.panchangCalendar)
        .orderBy("year")
        .orderBy("monthNumber")
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((doc) => panchang.PanchangCalendarModel.fromMap(doc.data()))
              .toList();
        });
  }

  @override
  Future<PanchangCalendarModel> fetchPanchangCalendarData() async {
    try {
      final response = await _api.callApi(
        apiTypes: ApiTypes.get,
        url: AppConstant.apiPanchang,
      );
      if (response.statusCode == 200) {
        debugPrint("Panchang Calendar Data: ${response.response?.data}");
        return PanchangCalendarModel.fromJson(response.response?.data ?? {});
      } else {
        debugPrint(
          "Failed to fetch Panchang Calendar Data: ${response.statusCode}",
        );
        return PanchangCalendarModel();
      }
    } catch (e) {
      debugPrint("Error fetching Panchang Calendar Data: $e");
      return PanchangCalendarModel();
    }
  }

  @override
  Stream<List<ThoughtModel>> fetchThoughts() {
    final today = DateTime.now();
    final todayStr =
        "${today.year.toString().padLeft(4, '0')}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}";
    debugPrint("Today's date: $todayStr");

    return fireStore
        .collection(AppConstant.thought)
        .where('date', isEqualTo: todayStr)
        .snapshots()
        .map((snapshot) {
          final list = snapshot.docs.map((doc) {
            return ThoughtModel.fromMap(doc.data());
          }).toList();
          return list.reversed.toList();
        });
  }

  @override
  Future<DayThoughtModel?> fetchDayThoughtData() async {
    try {
      final response = await _api.callApi(
        apiTypes: ApiTypes.get,
        url: AppConstant.daythoughts,
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> json = response.response?.data ?? {};
        Logger.log('Day Thought Data: $json');

        return DayThoughtModel.fromJson(json);
      } else {
        debugPrint("Failed to fetch day thought data: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      debugPrint("Error fetching day thought data: $e");
      return null;
    }
  }

  @override
  Stream<List<VratModel>> fetchVratData() {
    return fireStore.collection(AppConstant.vrat).snapshots().map((snapshot) {
      final list = snapshot.docs.map((doc) {
        return VratModel.fromMap(doc.data());
      }).toList();
      return list;
    });
  }

  @override
  Future<JapMalaModel> fetchJapMalaData() async {
    try {
      final response = await _api.callApi(
        apiTypes: ApiTypes.get,
        url: AppConstant.apiJapMala,
      );
      if (response.statusCode == 200) {
        return JapMalaModel.fromJson(response.response?.data ?? {});
      } else {
        debugPrint("Failed to fetch Jap Mala Data: ${response.statusCode}");
        return JapMalaModel();
      }
    } catch (e) {
      debugPrint("Error fetching Jap Mala Data: $e");
      return JapMalaModel();
    }
  }

  // @override
  // Stream<List<WallpaperModel>> fetchWallpaperData() {
  //   return fireStore.collection(AppConstant.wallpapers).snapshots().map((
  //     snapshot,
  //   ) {
  //     final list = snapshot.docs.map((doc) {
  //       return WallpaperModel.fromMap(doc.data());
  //     }).toList();
  //     return list;
  //   });
  // }

  @override
  Future<WallpaperModel?> fetchWallpaperData() async {
    try {
      final response = await _api.callApi(
        apiTypes: ApiTypes.get,
        url: AppConstant.wallpaper,
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> json = response.response?.data ?? {};
        Logger.log('Wallpaper Data: $json');

        return WallpaperModel.fromJson(json);
      } else {
        debugPrint("Failed to fetch wallpaper data: ${response.statusCode}");
        return null;
      }
    } catch (e, stack) {
      debugPrint("Error fetching wallpaper data: $e");
      debugPrint("$stack");
      return null;
    }
  }

  @override
  Future<WallpaperCategoryModel?> fetchWallpaperCategoryData() async {
    try {
      final response = await _api.callApi(
        apiTypes: ApiTypes.get,
        url: AppConstant.wallpaperCategory,
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> json = response.response?.data ?? {};
        Logger.log('Wallpaper Data: $json');

        return WallpaperCategoryModel.fromJson(json);
      } else {
        debugPrint("Failed to fetch wallpaper data: ${response.statusCode}");
        return null;
      }
    } catch (e, stack) {
      debugPrint("Error fetching wallpaper data: $e");
      debugPrint("$stack");
      return null;
    }
  }

  @override
  Future<SingleWallpaperModel?> fetchSingleWallpaperData(
    String wallpaperId,
  ) async {
    try {
      final response = await _api.callApi(
        apiTypes: ApiTypes.get,
        url: '${AppConstant.singleWallpaper}$wallpaperId',
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> json = response.response?.data ?? {};
        Logger.log('Wallpaper Data: $json');

        return SingleWallpaperModel.fromJson(json);
      } else {
        debugPrint("Failed to fetch wallpaper data: ${response.statusCode}");
        return null;
      }
    } catch (e, stack) {
      debugPrint("Error fetching wallpaper data: $e");
      debugPrint("$stack");
      return null;
    }
  }

  @override
  Future<WallpaperModel?> fetchWallpaperDataByName(String name) async {
    try {
      final response = await _api.callApi(
        apiTypes: ApiTypes.get,
        url: '${AppConstant.wallpaper}/?godName=$name',
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> json = response.response?.data ?? {};
        Logger.log('Wallpaper Data: $json');

        return WallpaperModel.fromJson(json);
      } else {
        debugPrint("Failed to fetch wallpaper data: ${response.statusCode}");
        return null;
      }
    } catch (e, stack) {
      debugPrint("Error fetching wallpaper data: $e");
      debugPrint("$stack");
      return null;
    }
  }

  // @override
  // Stream<List<WallpaperModel>> fetchWallpaperDataByName(String name) {
  //   return fireStore
  //       .collection(AppConstant.wallpapers)
  //       .where('godName', isEqualTo: name)
  //       .snapshots()
  //       .map((snapshot) {
  //         final list = snapshot.docs.map((doc) {
  //           return WallpaperModel.fromMap(doc.data());
  //         }).toList();
  //         return list;
  //       });
  // }

  // for daily panchang
  @override
  Future<DailyPanchangModel?> fetchDailyPanchangData() async {
    try {
      final response = await _api.callApi(
        apiTypes: ApiTypes.get,
        url: AppConstant.dailyPanchang,
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> json = response.response?.data ?? {};
        Logger.log('Daily Panchang Data: $json');

        return DailyPanchangModel.fromJson(json);
      } else {
        debugPrint(
          "Failed to fetch Daily Panchang Data: ${response.statusCode}",
        );
        return null;
      }
    } catch (e) {
      debugPrint("Error fetching Daily Panchang Data: $e");
      return null;
    }
  }

  @override
  Future<KathaCategoryModel?> fetchKathaCategoryData() async {
    try {
      final response = await _api.callApi(
        apiTypes: ApiTypes.get,
        url: AppConstant.kathaCategory,
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> json = response.response?.data ?? {};
        Logger.log('Katha Data: $json');

        return KathaCategoryModel.fromJson(json);
      } else {
        debugPrint("Failed to fetch katha data: ${response.statusCode}");
        return null;
      }
    } catch (e, stack) {
      debugPrint("Error fetching katha data: $e");
      debugPrint("$stack");
      return null;
    }
  }

  @override
  Future<KathaModel?> fetchKathaData() async {
    try {
      final response = await _api.callApi(
        apiTypes: ApiTypes.get,
        url: AppConstant.apiKatha,
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> json = response.response?.data ?? {};
        Logger.log('Katha Data: $json');

        return KathaModel.fromJson(json);
      } else {
        debugPrint("Failed to fetch katha data: ${response.statusCode}");
        return null;
      }
    } catch (e, stack) {
      debugPrint("Error fetching katha data: $e");
      debugPrint("$stack");
      return null;
    }
  }

  @override
  Future<SingleKathaModel?> fetchSingleKathaData(String kathaId) async {
    try {
      final response = await _api.callApi(
        apiTypes: ApiTypes.get,
        url: '${AppConstant.singleKatha}$kathaId',
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> json = response.response?.data ?? {};
        Logger.log('Katha Data: $json');

        return SingleKathaModel.fromJson(json);
      } else {
        debugPrint("Failed to fetch katha data: ${response.statusCode}");
        return null;
      }
    } catch (e, stack) {
      debugPrint("Error fetching katha data: $e");
      debugPrint("$stack");
      return null;
    }
  }

  @override
  Future<ChalisaModel?> fetchChalisaData() async {
    try {
      final response = await _api.callApi(
        apiTypes: ApiTypes.get,
        url: AppConstant.apiChalisa,
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> json = response.response?.data ?? {};
        Logger.log('Chalisa Data: $json');

        return ChalisaModel.fromJson(json);
      } else {
        debugPrint("Failed to fetch chalisa data: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      debugPrint("Error fetching chalisa data: $e");
      return null;
    }
  }

  @override
  Future<SingleChalisaModel?> fetchSingleChalisaData(String chalisaId) async {
    try {
      final response = await _api.callApi(
        apiTypes: ApiTypes.get,
        url: '${AppConstant.singleChalisa}$chalisaId',
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> json = response.response?.data ?? {};
        Logger.log('Chalisa Data: $json');

        return SingleChalisaModel.fromJson(json);
      } else {
        debugPrint("Failed to fetch chalisa data: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      debugPrint("Error fetching chalisa data: $e");
      return null;
    }
  }

  @override
  Future<MantraModel?> fetchMantraData() async {
    try {
      final response = await _api.callApi(
        apiTypes: ApiTypes.get,
        url: AppConstant.apiMantra,
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> json = response.response?.data ?? {};
        Logger.log('Mantra Data: $json');

        return MantraModel.fromJson(json);
      } else {
        debugPrint("Failed to fetch mantra data: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      debugPrint("Error fetching mantra data: $e");
      return null;
    }
  }

  @override
  Future<SingleMantraModel?> fetchSingleMantraData(String mantraId) async {
    try {
      final response = await _api.callApi(
        apiTypes: ApiTypes.get,
        url: '${AppConstant.singleMantra}$mantraId',
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> json = response.response?.data ?? {};
        Logger.log('Mantra Data: $json');

        return SingleMantraModel.fromJson(json);
      } else {
        debugPrint("Failed to fetch mantra data: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      debugPrint("Error fetching mantra data: $e");
      return null;
    }
  }

  @override
  Future<RashifalModel?> fetchRashifalData() async {
    try {
      final response = await _api.callApi(
        apiTypes: ApiTypes.get,
        url: AppConstant.apiRashifal,
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> json = response.response?.data ?? {};
        Logger.log('Rashifal Data: $json');

        return RashifalModel.fromJson(json);
      } else {
        debugPrint("Failed to fetch rashifal data: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      debugPrint("Error fetching rashifal data: $e");
      return null;
    }
  }

  // @override
  // Future<SingleRasifalModel?> fetchSingleRasifalData(String rasifalId) async {
  //   try {
  //     final response = await _api.callApi(
  //       apiTypes: ApiTypes.get,
  //       url: '${AppConstant.singleRasifal}/$rasifalId',
  //     );

  //     if (response.statusCode == 200) {
  //       final Map<String, dynamic> json = response.response?.data ?? {};
  //       Logger.log('Rasifal Data: $json');

  //       return SingleRasifalModel.fromJson(json);
  //     } else {
  //       debugPrint("Failed to fetch rasifal data: ${response.statusCode}");
  //       return null;
  //     }
  //   } catch (e, stack) {
  //     debugPrint("Error fetching rasifal data: $e");
  //     debugPrint("$stack");
  //     return null;
  //   }
  // }

  @override
  Future<SingleRasifalModel?> fetchSingleRasifalData(String rasifalId) async {
    try {
      final response = await _api.callApi(
        apiTypes: ApiTypes.get,
        url: '${AppConstant.singleRasifal}/$rasifalId',
      );

      if (response.statusCode == 200) {
        final dynamic responseData = response.response?.data;
        Logger.log('Rasifal Data: $responseData');

        // Handle array response - take first item
        Map<String, dynamic> json;
        if (responseData is List && responseData.isNotEmpty) {
          json = responseData.first as Map<String, dynamic>;
        } else if (responseData is Map<String, dynamic>) {
          json = responseData;
        } else {
          debugPrint("Unexpected response format: ${responseData.runtimeType}");
          return null;
        }
        return SingleRasifalModel.fromJson(json);
      } else {
        debugPrint("Failed to fetch rasifal data: ${response.statusCode}");
        return null;
      }
    } catch (e, stack) {
      debugPrint("Error fetching rasifal data: $e");
      debugPrint("$stack");
      return null;
    }
  }

  @override
  Future<ArtiModel?> fetchArtiData() async {
    try {
      final response = await _api.callApi(
        apiTypes: ApiTypes.get,
        url: AppConstant.arti,
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> json = response.response?.data ?? {};
        Logger.log('Arti Data: $json');

        return ArtiModel.fromJson(json);
      } else {
        debugPrint("Failed to fetch arti data: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      debugPrint("Error fetching arti data: $e");
      return null;
    }
  }

  @override
  Future<SingleArtiModel?> fetchSingleArtiData(String artiId) async {
    try {
      final response = await _api.callApi(
        apiTypes: ApiTypes.get,
        url: '${AppConstant.singleArti}$artiId',
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> json = response.response?.data ?? {};
        Logger.log('Mantra Data: $json');

        return SingleArtiModel.fromJson(json);
      } else {
        debugPrint("Failed to fetch mantra data: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      debugPrint("Error fetching mantra data: $e");
      return null;
    }
  }

  @override
  Future<List<PujaModel>?> fetchPujaData() async {
    try {
      final response = await _api.callApi(
        apiTypes: ApiTypes.get,
        url: AppConstant.puja,
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = response.response?.data ?? [];
        Logger.log('Chalisa Data: $jsonList');

        return jsonList.map((json) => PujaModel.fromJson(json)).toList();
      } else {
        debugPrint("Failed to fetch puja data: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      debugPrint("Error fetching pujal data: $e");
      return null;
    }
  }

   @override
  Future<SinglePujaModel?> fetchSinglePujaData(String pujaId) async {
    try {
      final response = await _api.callApi(
        apiTypes: ApiTypes.get,
        url: '${AppConstant.puja}$pujaId',
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> json = response.response?.data ?? {};
        Logger.log('Puja Data: $json');

        return SinglePujaModel.fromJson(json);
      } else {
        debugPrint("Failed to fetch puja data: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      debugPrint("Error fetching puja data: $e");
      return null;
    }
  }
}
