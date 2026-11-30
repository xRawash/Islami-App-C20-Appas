import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/domain/entities/sura_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/data/datasources/islami_audio_handler.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/presentation/cubit/audio_player_state.dart';

@lazySingleton
class AudioPlayerCubit extends Cubit<AudioPlayerState> {
  final IslamiAudioHandler _audioHandler;
  StreamSubscription<PlayerState>? _playerSub;
  StreamSubscription<Duration>? _durationSub;
  StreamSubscription<Duration>? _positionSub;

  AudioPlayerCubit(this._audioHandler) : super(const AudioPlayerState()) {
    _playerSub = _audioHandler.playerStateStream.listen((playerState) {
      if (isClosed) return;
      final shouldClearUrl =
          playerState == PlayerState.completed ||
          (playerState == PlayerState.stopped &&
              _audioHandler.currentUrl == null);
      emit(
        state.copyWith(
          currentlyPlayingUrl: shouldClearUrl ? null : _audioHandler.currentUrl,
          currentlyPlayingTitle:
              shouldClearUrl ? null : _audioHandler.currentTitle,
          clearUrl: shouldClearUrl,
          playerState: playerState,
          isMuted: shouldClearUrl ? false : state.isMuted,
          position: shouldClearUrl ? Duration.zero : state.position,
          duration: shouldClearUrl ? Duration.zero : state.duration,
        ),
      );
    });

    _durationSub = _audioHandler.durationStream.listen((duration) {
      if (isClosed || state.currentlyPlayingUrl == null) return;
      emit(state.copyWith(duration: duration));
    });

    _positionSub = _audioHandler.positionStream.listen((position) {
      if (isClosed || state.currentlyPlayingUrl == null) return;
      final clamped =
          state.duration > Duration.zero && position > state.duration
              ? state.duration
              : position;
      emit(state.copyWith(position: clamped));
    });
  }

  Future<void> playOrPause({
    required String url,
    required String title,
    SuraEntity? sura,
    String? reciterName,
  }) async {
    if (state.currentlyPlayingUrl == url &&
        state.playerState == PlayerState.playing) {
      await _audioHandler.pause();
    } else if (state.currentlyPlayingUrl == url &&
        state.playerState == PlayerState.paused) {
      await _audioHandler.play();
    } else {
      emit(
        state.copyWith(
          currentlyPlayingUrl: url,
          currentlyPlayingTitle: title,
          currentlyPlayingSura: sura,
          currentlyPlayingReciterName: reciterName,
          clearSura: sura == null,
          isMuted: false,
          position: Duration.zero,
          duration: Duration.zero,
        ),
      );
      try {
        await _audioHandler.playUrl(url: url, title: title);
      } catch (_) {
        if (!isClosed) {
          emit(
            state.copyWith(
              playerState: PlayerState.stopped,
              clearUrl: true,
              isMuted: false,
              position: Duration.zero,
              duration: Duration.zero,
            ),
          );
        }
      }
    }
  }

  void requestNavigateToPlayer() {
    if (!state.hasActiveAudio) return;
    emit(state.copyWith(navigationRequestId: state.navigationRequestId + 1));
  }

  Future<void> seek(Duration position) async {
    if (state.currentlyPlayingUrl == null || state.duration <= Duration.zero) {
      return;
    }
    final clamped = position < Duration.zero
        ? Duration.zero
        : (position > state.duration ? state.duration : position);
    emit(state.copyWith(position: clamped));
    await _audioHandler.seek(clamped);
  }

  Future<void> pause() async {
    await _audioHandler.pause();
  }

  Future<void> stop() async {
    emit(
      state.copyWith(
        clearUrl: true,
        isMuted: false,
        position: Duration.zero,
        duration: Duration.zero,
      ),
    );
    await _audioHandler.stop();
  }

  Future<void> toggleMute() async {
    final nextMuted = !state.isMuted;
    emit(state.copyWith(isMuted: nextMuted));
    await _audioHandler.setVolume(nextMuted ? 0.0 : 1.0);
  }

  @override
  Future<void> close() async {
    await _playerSub?.cancel();
    await _durationSub?.cancel();
    await _positionSub?.cancel();
    return super.close();
  }
}
