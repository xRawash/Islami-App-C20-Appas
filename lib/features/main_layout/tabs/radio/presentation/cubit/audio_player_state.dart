import 'package:audioplayers/audioplayers.dart';
import 'package:equatable/equatable.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/quran/domain/entities/sura_entity.dart';

class AudioPlayerState extends Equatable {
  final String? currentlyPlayingUrl;
  final String? currentlyPlayingTitle;
  final SuraEntity? currentlyPlayingSura;
  final PlayerState playerState;
  final bool isMuted;
  final Duration position;
  final Duration duration;
  final int navigationRequestId;

  const AudioPlayerState({
    this.currentlyPlayingUrl,
    this.currentlyPlayingTitle,
    this.currentlyPlayingSura,
    this.playerState = PlayerState.stopped,
    this.isMuted = false,
    this.position = Duration.zero,
    this.duration = Duration.zero,
    this.navigationRequestId = 0,
  });

  bool get hasActiveAudio =>
      currentlyPlayingUrl != null &&
      (playerState == PlayerState.playing || playerState == PlayerState.paused);

  Duration get remaining {
    final diff = duration - position;
    return diff.isNegative ? Duration.zero : diff;
  }

  AudioPlayerState copyWith({
    String? currentlyPlayingUrl,
    String? currentlyPlayingTitle,
    SuraEntity? currentlyPlayingSura,
    bool clearUrl = false,
    bool clearSura = false,
    PlayerState? playerState,
    bool? isMuted,
    Duration? position,
    Duration? duration,
    int? navigationRequestId,
  }) {
    return AudioPlayerState(
      currentlyPlayingUrl:
          clearUrl ? null : (currentlyPlayingUrl ?? this.currentlyPlayingUrl),
      currentlyPlayingTitle: clearUrl
          ? null
          : (currentlyPlayingTitle ?? this.currentlyPlayingTitle),
      currentlyPlayingSura: (clearUrl || clearSura)
          ? null
          : (currentlyPlayingSura ?? this.currentlyPlayingSura),
      playerState: playerState ?? this.playerState,
      isMuted: isMuted ?? this.isMuted,
      position: position ?? this.position,
      duration: duration ?? this.duration,
      navigationRequestId: navigationRequestId ?? this.navigationRequestId,
    );
  }

  @override
  List<Object?> get props => [
        currentlyPlayingUrl,
        currentlyPlayingTitle,
        currentlyPlayingSura,
        playerState,
        isMuted,
        position,
        duration,
        navigationRequestId,
      ];
}
