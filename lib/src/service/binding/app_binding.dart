import 'package:bhakti_bhav/src/application/arti/arti_controller.dart';
import 'package:bhakti_bhav/src/application/audio/audio_player_controller.dart';
import 'package:bhakti_bhav/src/application/auth/auth_controller.dart';
import 'package:bhakti_bhav/src/application/chalisa/chalisa_controller.dart';
import 'package:bhakti_bhav/src/application/home/home_controller.dart';
import 'package:bhakti_bhav/src/application/katha/katha_controller.dart';
import 'package:bhakti_bhav/src/application/mantra/mantra_controller.dart';
import 'package:bhakti_bhav/src/core/api/api_calling.dart';
import 'package:bhakti_bhav/src/core/network/network_info.dart';
import 'package:bhakti_bhav/src/data/repository/auth/authentication_repository_impl.dart';
import 'package:bhakti_bhav/src/data/repository/home/home_repository_impl.dart';
import 'package:bhakti_bhav/src/domain/repository/auth/authentication_repository.dart';
import 'package:bhakti_bhav/src/domain/repository/home/home_repository.dart';
import 'package:get/get.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    // Network info
    Get.put<NetworkInfoI>(NetworkInfo(), permanent: true);

    // API
    Get.put(ApiCalling(), permanent: true);
    Get.put<AudioPlayerController>(AudioPlayerController(), permanent: true);

    // Repositories
    Get.put<AuthenticationRepository>(
      AuthenticationRepositoryImpl(Get.find<ApiCalling>()),
      permanent: true,
    );
    Get.put<HomeRepository>(
      HomeRepositoryImpl(Get.find<ApiCalling>()),
      permanent: true,
    );

    Get.put<AuthController>(
      AuthController(Get.find<AuthenticationRepository>()),
      permanent: true,
    );

    // Controllers
    Get.put<HomeController>(
      HomeController(Get.find<HomeRepository>()),
      permanent: true,
    );

    Get.put<ChalisaController>(
      ChalisaController(Get.find<HomeRepository>()),
      permanent: true,
    );
    Get.put<ArtiController>(
      ArtiController(Get.find<HomeRepository>()),
      permanent: true,
    );
    Get.put<MantraController>(
      MantraController(Get.find<HomeRepository>()),
      permanent: true,
    );
    Get.put<KathaController>(
      KathaController(Get.find<HomeRepository>()),
      permanent: true,
    );

    
  }
}
