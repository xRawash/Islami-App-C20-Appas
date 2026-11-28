import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/radio/data/datasources/islami_audio_handler.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/radio/presentation/cubit/audio_player_state.dart';

@lazySingleton
class AudioPlayerCubit extends Cubit<AudioPlayerState> {
  final IslamiAudioHandler _audioHandler;
  StreamSubscription<PlayerState>? _playerSub;

  AudioPlayerCubit(this._audioHandler) : super(const AudioPlayerState()) {
    _playerSub = _audioHandler.playerStateStream.listen((playerState) {
      if (!isClosed) {
        emit(
          state.copyWith(
            playerState: playerState,
            clearUrl: playerState == PlayerState.stopped ||
                playerState == PlayerState.completed,
          ),
        );
      }
    });
  }

  Future<void> playOrPause({
    required String url,
    required String title,
  }) async {
    if (state.currentlyPlayingUrl == url &&
        state.playerState == PlayerState.playing) {
      await _audioHandler.pause();
    } else if (state.currentlyPlayingUrl == url &&
        state.playerState == PlayerState.paused) {
      await _audioHandler.play();
    } else {
      emit(state.copyWith(currentlyPlayingUrl: url));
      await _audioHandler.playUrl(url: url, title: title);
    }
  }

  Future<void> pause() async {
    await _audioHandler.pause();
  }

  Future<void> stop() async {
    emit(state.copyWith(clearUrl: true));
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
    return super.close();
  }
}
