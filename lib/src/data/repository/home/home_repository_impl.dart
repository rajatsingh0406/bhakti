import 'package:bhakti_bhav/src/core/api/api_calling.dart';
import 'package:bhakti_bhav/src/core/api/app_constant.dart';
import 'package:bhakti_bhav/src/data/model/home/feature_category_model.dart';
import 'package:bhakti_bhav/src/data/model/home/jaap_mala_model.dart';
import 'package:bhakti_bhav/src/data/model/home/panchang_calendar_model.dart';
import 'package:bhakti_bhav/src/data/model/home/rasifal_model.dart';
import 'package:bhakti_bhav/src/data/model/home/thought_model.dart';
import 'package:bhakti_bhav/src/data/model/home/vrat_model.dart';
import 'package:bhakti_bhav/src/data/model/home/wallpaper_model.dart';
import 'package:bhakti_bhav/src/domain/repository/home/home_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class HomeRepositoryImpl implements HomeRepository {
  final ApiCalling _api;
  // Implement your repository methods here
  HomeRepositoryImpl(this._api);

  FirebaseFirestore fireStore = FirebaseFirestore.instance;

  @override
  // Stream<List<FeatureCategoryModel>> fetchFeatureCategory() {
  //   return fireStore.collection(AppConstant.featureCategory).snapshots().map((
  //     snapshot,
  //   ) {
  //     return snapshot.docs.map((doc) {
  //       return FeatureCategoryModel.fromMap(doc.data());
  //     }).toList();
  //   });
  // }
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
  Stream<List<PanchangCalendarModel>> fetchPanchangCalendar() {
    return fireStore
        .collection(AppConstant.panchangCalendar)
        .orderBy("year")
        .orderBy("monthNumber")
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((doc) => PanchangCalendarModel.fromMap(doc.data()))
              .toList();
        });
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
  Stream<List<VratModel>> fetchVratData() {
    return fireStore.collection(AppConstant.vrat).snapshots().map((snapshot) {
      final list = snapshot.docs.map((doc) {
        return VratModel.fromMap(doc.data());
      }).toList();
      return list;
    });
  }

  @override
  Stream<List<RashifalModel>> fetchRashifalData() {
    return fireStore.collection(AppConstant.rashifal).snapshots().map((
      snapshot,
    ) {
      final list = snapshot.docs.map((doc) {
        return RashifalModel.fromMap(doc.data());
      }).toList();
      return list;
    });
  }

  Stream<List<JapMala>> fetchJapMalaData() {
    return fireStore.collection(AppConstant.japMala).snapshots().map((
      snapshot,
    ) {
      final list = snapshot.docs.map((doc) {
        return JapMala.fromMap(doc.data());
      }).toList();
      return list.reversed.toList();
    });
  }

  @override
  Stream<List<WallpaperModel>> fetchWallpaperData() {
    return fireStore.collection(AppConstant.wallpapers).snapshots().map((
      snapshot,
    ) {
      final list = snapshot.docs.map((doc) {
        return WallpaperModel.fromMap(doc.data());
      }).toList();
      return list;
    });
  }

  @override
  Stream<List<WallpaperModel>> fetchWallpaperDataByName(String name) {
    return fireStore
        .collection(AppConstant.wallpapers)
        .where('godName', isEqualTo: name)
        .snapshots()
        .map((snapshot) {
          final list = snapshot.docs.map((doc) {
            return WallpaperModel.fromMap(doc.data());
          }).toList();
          return list;
        });
  }
}
