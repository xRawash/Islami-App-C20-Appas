import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/presentation/cubit/audio_player_cubit.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/presentation/cubit/audio_player_state.dart';

class MiniAudioPlayerBar extends StatelessWidget {
  const MiniAudioPlayerBar({
    super.key,
    this.onTap,
    this.useBottomSafeArea = false,
  });

  final VoidCallback? onTap;
  final bool useBottomSafeArea;

  String _formatDuration(Duration duration) {
    final totalSeconds = duration.inSeconds.clamp(0, 86400 * 10);
    final hours = totalSeconds ~/ 3600;
    final minutes = (totalSeconds % 3600) ~/ 60;
    final seconds = totalSeconds % 60;
    final mm = minutes.toString().padLeft(2, '0');
    final ss = seconds.toString().padLeft(2, '0');
    if (hours > 0) {
      return '$hours:$mm:$ss';
    }
    return '$mm:$ss';
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AudioPlayerCubit, AudioPlayerState>(
      builder: (context, state) {
        if (!state.hasActiveAudio) {
          return const SizedBox.shrink();
        }

        final bool isPlaying = state.playerState == PlayerState.playing;
        final bool hasDuration = state.duration > Duration.zero;
        final double progress = hasDuration
            ? (state.position.inMilliseconds / state.duration.inMilliseconds)
                .clamp(0.0, 1.0)
            : 0.0;

        final String subtitle = hasDuration
            ? '${isPlaying ? 'Playing' : 'Paused'} • -${_formatDuration(state.remaining)}'
            : (isPlaying ? 'Live Radio' : 'Paused');

        return Material(
          color: ColorsManager.black,
          elevation: 8,
          child: SafeArea(
            top: false,
            bottom: useBottomSafeArea,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (hasDuration)
                  LinearProgressIndicator(
                    value: progress,
                    minHeight: context.h(2.5),
                    backgroundColor: ColorsManager.gold.withValues(alpha: 0.2),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      ColorsManager.gold,
                    ),
                  )
                else
                  Container(
                    height: 1,
                    color: ColorsManager.gold.withValues(alpha: 0.35),
                  ),
                InkWell(
                  onTap: onTap,
                  child: Padding(
                    padding: context.edgeInsets(horizontal: 12, vertical: 8),
                    child: Row(
                      children: [
                        Container(
                          width: context.w(36),
                          height: context.w(36),
                          decoration: BoxDecoration(
                            color: ColorsManager.gold.withValues(alpha: 0.16),
                            borderRadius: context.borderRadius(all: 10),
                          ),
                          child: Icon(
                            isPlaying
                                ? Icons.graphic_eq_rounded
                                : Icons.music_note_rounded,
                            color: ColorsManager.gold,
                            size: context.sp(20),
                          ),
                        ),
                        context.horizontalSpace(10),
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                state.currentlyPlayingTitle ?? 'Now Playing',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: ColorsManager.ofWhite,
                                  fontSize: context.sp(14),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              context.verticalSpace(2),
                              Text(
                                subtitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: ColorsManager.gold,
                                  fontSize: context.sp(11),
                                  fontWeight: FontWeight.w500,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            final url = state.currentlyPlayingUrl;
                            if (url != null) {
                              context.read<AudioPlayerCubit>().playOrPause(
                                    url: url,
                                    title:
                                        state.currentlyPlayingTitle ?? 'Audio',
                                  );
                            }
                          },
                          tooltip: isPlaying ? 'Pause' : 'Play',
                          icon: Icon(
                            isPlaying
                                ? Icons.pause_rounded
                                : Icons.play_arrow_rounded,
                            color: ColorsManager.gold,
                            size: context.sp(26),
                          ),
                        ),
                        IconButton(
                          onPressed: () =>
                              context.read<AudioPlayerCubit>().stop(),
                          tooltip: 'Stop',
                          icon: Icon(
                            Icons.stop_rounded,
                            color: ColorsManager.gold,
                            size: context.sp(26),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
