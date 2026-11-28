import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

class RadioPlayerManager {
  static final AudioPlayer _player = AudioPlayer();
  static String? _currentPlayingUrl;
  static bool _isMuted = false;

  static final ValueNotifier<String?> currentlyPlayingUrlNotifier =
      ValueNotifier<String?>(null);
  static final ValueNotifier<PlayerState> playerStateNotifier =
      ValueNotifier<PlayerState>(PlayerState.stopped);
  static final ValueNotifier<bool> isMutedNotifier =
      ValueNotifier<bool>(false);

  static bool _isInitialized = false;

  static void init() {
    if (_isInitialized) return;
    _isInitialized = true;
    _player.onPlayerStateChanged.listen((state) {
      playerStateNotifier.value = state;
    });
  }

  static Future<void> play(String url) async {
    init();
    if (_currentPlayingUrl == url &&
        playerStateNotifier.value == PlayerState.playing) {
      await _player.pause();
    } else {
      await _player.stop();
      _currentPlayingUrl = url;
      currentlyPlayingUrlNotifier.value = url;
      await _player.play(UrlSource(url));
    }
  }

  static Future<void> pause() async {
    await _player.pause();
  }

  static Future<void> stop() async {
    _currentPlayingUrl = null;
    currentlyPlayingUrlNotifier.value = null;
    await _player.stop();
  }

  static Future<void> toggleMute() async {
    _isMuted = !_isMuted;
    isMutedNotifier.value = _isMuted;
    await _player.setVolume(_isMuted ? 0.0 : 1.0);
  }
}
