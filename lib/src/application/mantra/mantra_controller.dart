import 'package:audioplayers/audioplayers.dart';
import 'package:bhakti_bhav/src/application/audio/audio_player_controller.dart';
import 'package:bhakti_bhav/src/data/model/chalisa/chalisa_model..dart';
import 'package:bhakti_bhav/src/data/model/chalisa/single_chalisa_model.dart';
import 'package:bhakti_bhav/src/domain/repository/home/home_repository.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class MantraController extends GetxController {
  static MantraController get to => Get.find();

  final HomeRepository _homeRepository;

  MantraController(this._homeRepository);

  final AudioPlayerController _audioController = Get.find<AudioPlayerController>();

  var isHindi = true.obs;
  final player = AudioPlayer();
  var isPlaying = false.obs;
  var currentIndex = (-1).obs; 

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

   void playMantra(String audioUrl, int index) {
    final track = _audioController.setTrack(
      id: 'mantra_$index',
      title: 'मंत्र $index',
      thumbnail: '',
      audioUrl: audioUrl,
      gif: '',
      liked: false,
    );
    _audioController.play(track);
  }

  Future<ChalisaModel?> fetchChalisaData() {
    return _homeRepository.fetchChalisaData();
  }

  Future<SingleChalisaModel?> fetchSingleChalisaData(String chalisaId) {
    return _homeRepository.fetchSingleChalisaData(chalisaId);
  }

  // Future<void> playMantra(String url) async {
  //   debugPrint('this is the url --- $url');
  //   try {
  //     await player.setUrl(url);
  //     player.play();
  //     isPlaying.value = true;

  //     player.playerStateStream.listen((state) {
  //       if (state.playing == false) {
  //         isPlaying.value = false;
  //       }
  //     });
  //   } catch (e) {
  //     print("Error playing audio: $e");
  //   }
  // }

  // Future<void> playMantra(String url, int index) async {
  //   debugPrint('Playing mantra url: $url');
  //   try {
  //     // If the same mantra is playing → toggle pause
  //     if (currentIndex.value == index && isPlaying.value) {
  //       await player.pause();
  //       isPlaying.value = false;
  //       return;
  //     }

  //     // Otherwise, play new mantra
  //     await player.stop();
  //     await player.play(UrlSource(url));

  //     currentIndex.value = index;
  //     isPlaying.value = true;

  //     // player.onPlayerStateChanged.listen((state) {
  //     //   if (state.processingState == ProcessingState.completed) {
  //     //     // reset after finishing
  //     //     isPlaying.value = false;
  //     //     currentIndex.value = -1;
  //     //   }
  //     // });
  //   } catch (e) {
  //     debugPrint("Error playing audio: $e");
  //   }
  // }

  void pauseMantra() {
    player.pause();
    isPlaying.value = false;
  }

  @override
  void onClose() {
    player.dispose();
    super.onClose();
  }
}
