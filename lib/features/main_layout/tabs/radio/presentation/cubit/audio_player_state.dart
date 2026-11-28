import 'package:audioplayers/audioplayers.dart';
import 'package:equatable/equatable.dart';

class AudioPlayerState extends Equatable {
  final String? currentlyPlayingUrl;
  final PlayerState playerState;
  final bool isMuted;

  const AudioPlayerState({
    this.currentlyPlayingUrl,
    this.playerState = PlayerState.stopped,
    this.isMuted = false,
  });

  AudioPlayerState copyWith({
    String? currentlyPlayingUrl,
    bool clearUrl = false,
    PlayerState? playerState,
    bool? isMuted,
  }) {
    return AudioPlayerState(
      currentlyPlayingUrl:
          clearUrl ? null : (currentlyPlayingUrl ?? this.currentlyPlayingUrl),
      playerState: playerState ?? this.playerState,
      isMuted: isMuted ?? this.isMuted,
    );
  }

  @override
  List<Object?> get props => [currentlyPlayingUrl, playerState, isMuted];
}
