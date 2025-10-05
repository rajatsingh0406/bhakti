import 'package:bhakti_bhav/src/data/model/chalisa/chalisa_model..dart';
import 'package:bhakti_bhav/src/data/model/chalisa/single_chalisa_model.dart';
import 'package:bhakti_bhav/src/domain/repository/home/home_repository.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class KathaController extends GetxController {
  static KathaController get to => Get.find();

  final HomeRepository _homeRepository;

  KathaController(this._homeRepository);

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

  Future<ChalisaModel?> fetchChalisaData() {
    return _homeRepository.fetchChalisaData();
  }

  Future<SingleChalisaModel?> fetchSingleChalisaData(String chalisaId) {
    return _homeRepository.fetchSingleChalisaData(chalisaId);
  }
}
