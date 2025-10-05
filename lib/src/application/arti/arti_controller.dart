import 'package:bhakti_bhav/src/data/model/arti/arti_model.dart';
import 'package:bhakti_bhav/src/data/model/arti/single_arti_model.dart';
import 'package:bhakti_bhav/src/domain/repository/home/home_repository.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ArtiController extends GetxController {
  static ArtiController get to => Get.find();

  final HomeRepository _homeRepository;

  ArtiController(this._homeRepository);

  var isHindi = true.obs;

  // default font size
  var fontSize = 14.sp.obs;

  void toggleLanguage() {
    isHindi.value = !isHindi.value;
  }

  void increaseFont() {
    fontSize.value = fontSize.value + 2;
  }

  void resetFont() {
    fontSize.value = 14.sp;
  }

  Future<ArtiModel?> fetchArtiData() {
    return _homeRepository.fetchArtiData();
  }

  Future<SingleArtiModel?> fetchSingleChalisaData(String artiId) {
    return _homeRepository.fetchSingleArtiData(artiId);
  }
}
