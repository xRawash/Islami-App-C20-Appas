import 'dart:async';

import 'package:audio_service/audio_service.dart';
import 'package:audioplayers/audioplayers.dart';

class IslamiAudioHandler extends BaseAudioHandler {
  final AudioPlayer _player;
  StreamSubscription<PlayerState>? _stateSub;
  StreamSubscription<Duration>? _durationSub;

  IslamiAudioHandler(this._player) {
    _configureAudioContext();
    _stateSub = _player.onPlayerStateChanged.listen(_broadcastState);
    _durationSub = _player.onDurationChanged.listen((duration) {
      final current = mediaItem.value;
      if (current != null && duration > Duration.zero) {
        mediaItem.add(current.copyWith(duration: duration));
      }
    });
  }

  Future<void> _configureAudioContext() async {
    await _player.setAudioContext(
      AudioContext(
        android: const AudioContextAndroid(
          isSpeakerphoneOn: false,
          stayAwake: true,
          contentType: AndroidContentType.music,
          usageType: AndroidUsageType.media,
          audioFocus: AndroidAudioFocus.gain,
        ),
        iOS: AudioContextIOS(
          category: AVAudioSessionCategory.playback,
        ),
      ),
    );
  }

  Stream<PlayerState> get playerStateStream => _player.onPlayerStateChanged;

  Stream<Duration> get durationStream => _player.onDurationChanged;

  Stream<Duration> get positionStream => _player.onPositionChanged;

  String? get currentUrl => mediaItem.value?.id;

  String? get currentTitle => mediaItem.value?.title;

  void _broadcastState(PlayerState state) {
    final isPlaying = state == PlayerState.playing;
    final processingState = switch (state) {
      PlayerState.playing || PlayerState.paused => AudioProcessingState.ready,
      PlayerState.completed => AudioProcessingState.completed,
      PlayerState.stopped || PlayerState.disposed => AudioProcessingState.idle,
    };

    playbackState.add(
      playbackState.value.copyWith(
        controls: [
          if (isPlaying) MediaControl.pause else MediaControl.play,
          MediaControl.stop,
        ],
        systemActions: const {
          MediaAction.play,
          MediaAction.pause,
          MediaAction.stop,
          MediaAction.seek,
        },
        androidCompactActionIndices: const [0, 1],
        processingState: processingState,
        playing: isPlaying,
      ),
    );
  }

  Future<void> playUrl({
    required String url,
    required String title,
    double volume = 1.0,
  }) async {
    mediaItem.add(
      MediaItem(
        id: url,
        album: 'Islami',
        title: title,
        artist: 'Islami Radio',
      ),
    );
    try {
      await _player.stop();
      await _player.play(UrlSource(url), volume: volume);
    } catch (_) {
      mediaItem.add(null);
      rethrow;
    }
  }

  Future<void> setVolume(double volume) async {
    await _player.setVolume(volume);
  }

  @override
  Future<void> play() async {
    await _player.resume();
  }

  @override
  Future<void> pause() async {
    await _player.pause();
  }

  @override
  Future<void> seek(Duration position) async {
    await _player.seek(position);
    playbackState.add(
      playbackState.value.copyWith(updatePosition: position),
    );
  }

  @override
  Future<void> stop() async {
    mediaItem.add(null);
    await _player.stop();
    playbackState.add(
      playbackState.value.copyWith(
        processingState: AudioProcessingState.idle,
        playing: false,
      ),
    );
    await super.stop();
  }

  Future<void> dispose() async {
    await _stateSub?.cancel();
    await _durationSub?.cancel();
    await _player.dispose();
  }
}
