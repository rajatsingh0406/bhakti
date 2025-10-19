import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:get/get.dart';

class AudioPlayerController extends GetxController {
  static AudioPlayerController get to => Get.find();

  final AudioPlayer _audioPlayer = AudioPlayer();

  // Observable variables
  final Rx<Track?> _currentTrack = Rx<Track?>(null);
  final RxBool _isPlaying = false.obs;
  final RxBool _isLoading = false.obs;
  final Rx<Duration> _position = Duration.zero.obs;
  final Rx<Duration> _duration = Duration.zero.obs;
  final RxBool _isPlayerVisible = false.obs;
  final RxBool _isRepeating = false.obs;
  final Rx<String?> _repeatTrackId = Rx<String?>(null);

  ConcatenatingAudioSource _playlist = ConcatenatingAudioSource(children: []);

  // Getters
  AudioPlayer get audioPlayer => _audioPlayer;
  Track? get currentTrack => _currentTrack.value;
  bool get isPlaying => _isPlaying.value;
  bool get isLoading => _isLoading.value;
  Duration get position => _position.value;
  Duration get duration => _duration.value;
  bool get isPlayerVisible => _isPlayerVisible.value;
  bool get isRepeating => _isRepeating.value;
  String? get repeatTrackId => _repeatTrackId.value;

  // ✅ Get full duration as formatted string
  String get fullDurationText => getFormattedTime(_duration.value);

  // ✅ Get current position as formatted string
  String get currentPositionText => getFormattedTime(_position.value);

  // ✅ Get remaining time
  String get remainingTimeText {
    final remaining = _duration.value - _position.value;
    return getFormattedTime(remaining);
  }

  @override
  void onInit() {
    super.onInit();
    _initializeListeners();
  }

  void _initializeListeners() {
    // Listen to position changes
    _audioPlayer.positionStream.listen((position) {
      _position.value = position;
    });

    // Listen to duration changes
    _audioPlayer.durationStream.listen((duration) {
      _duration.value = duration ?? Duration.zero;
      debugPrint(
        'Full duration: ${getFormattedTime(_duration.value)}',
      ); // ✅ Debug print
    });

    // Listen to player state changes
    _audioPlayer.playerStateStream.listen((state) {
      _isLoading.value =
          state.processingState == ProcessingState.loading ||
          state.processingState == ProcessingState.buffering;

      _isPlaying.value = state.playing;

      // ✅ Handle completion with repeat logic
      if (state.processingState == ProcessingState.completed) {
        if (_isRepeating.value &&
            _currentTrack.value?.id == _repeatTrackId.value) {
          // Repeat the current track
          debugPrint('Repeating track: ${_currentTrack.value?.title}');
          _audioPlayer.seek(Duration.zero);
          _audioPlayer.play();
        } else {
          // Normal completion behavior
          _isPlaying.value = false;
          _position.value = Duration.zero;
        }
      }
    });
  }

  Track setTrack({
    required String id,
    required String title,
    required String thumbnail,
    required String audioUrl,
    required String gif,
    required bool liked,
  }) => Track(
    id: id,
    title: title,
    thumbnail: thumbnail,
    audioUrl: audioUrl,
    gif: gif,
    liked: liked,
  );

  Future<void> play(Track track) async {
    try {
      _isLoading.value = true;

      // Set current track and show player
      _currentTrack.value = track;
      _isPlayerVisible.value = true;

      _playlist = ConcatenatingAudioSource(
        children: [
          AudioSource.uri(
            Uri.parse(track.audioUrl),
            tag: MediaItem(
              id: track.id,
              title: track.title,
              artist: 'Bhakti Bhav',
              artUri: Uri.parse(track.thumbnail),
            ),
          ),
        ],
      );

      await _audioPlayer.setAudioSource(_playlist);
      await _audioPlayer.play();

      debugPrint('Playing track: ${track.title}');

      // ✅ Print duration after loading
      debugPrint('Track duration: ${getFormattedTime(_duration.value)}');
    } catch (e) {
      debugPrint('Error playing audio: $e');
      _isLoading.value = false;

      Get.snackbar(
        'Error',
        'Failed to play audio',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> pause() async {
    await _audioPlayer.pause();
  }

  Future<void> stop() async {
    await _audioPlayer.stop();
    _currentTrack.value = null;
    _isPlayerVisible.value = false;
    _position.value = Duration.zero;
  }

  Future<void> seek(Duration duration) async {
    await _audioPlayer.seek(duration);
  }

  Future<void> togglePlayPause() async {
    if (_isPlaying.value) {
      await pause();
    } else {
      if (_currentTrack.value != null) {
        await _audioPlayer.play();
      }
    }
  }

  Future<void> reload() async {
    try {
      if (_currentTrack.value != null) {
        debugPrint('Reloading audio from beginning');

        // Simply seek to the beginning
        await _audioPlayer.seek(Duration.zero);

        debugPrint('Audio reloaded successfully');
      }
    } catch (e) {
      debugPrint('Error reloading audio: $e');
    }
  }

  // ✅ Enhanced formatted time method with better formatting
  String getFormattedTime(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');

    final hours = duration.inHours;
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));

    // ✅ Show hours only if duration is more than 1 hour
    if (hours > 0) {
      return '$hours:$minutes:$seconds';
    } else {
      return '$minutes:$seconds';
    }
  }

  // ✅ Get progress percentage
  double get progress {
    if (_duration.value.inMilliseconds == 0) return 0.0;
    return _position.value.inMilliseconds / _duration.value.inMilliseconds;
  }

  // ✅ Get duration in different formats
  String get durationInMinutes {
    final totalMinutes = _duration.value.inMinutes;
    if (totalMinutes < 60) {
      return '$totalMinutes min';
    } else {
      final hours = totalMinutes ~/ 60;
      final minutes = totalMinutes % 60;
      return '${hours}h ${minutes}m';
    }
  }

  // Method to toggle repeat for a specific track
  void toggleRepeat(String trackId) {
    if (_repeatTrackId.value == trackId) {
      // Turn off repeat
      _isRepeating.value = false;
      _repeatTrackId.value = null;
      debugPrint('Repeat turned OFF for track: $trackId');
    } else {
      // Turn on repeat for this track
      _isRepeating.value = true;
      _repeatTrackId.value = trackId;
      debugPrint('Repeat turned ON for track: $trackId');
    }
  }

  // Check if a specific track is set to repeat
  bool isTrackRepeating(String trackId) {
    return _isRepeating.value && _repeatTrackId.value == trackId;
  }

  @override
  void onClose() {
    _audioPlayer.dispose();
    super.onClose();
  }
}

class Track {
  final String id;
  final String title;
  final String thumbnail;
  final String audioUrl;
  final String gif;
  final bool liked;

  Track({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.audioUrl,
    required this.gif,
    required this.liked,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Track && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
