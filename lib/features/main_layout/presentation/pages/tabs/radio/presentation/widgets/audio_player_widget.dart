import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/domain/entities/sura_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/presentation/cubit/audio_player_cubit.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/presentation/cubit/audio_player_state.dart';

class AudioPlayerWidget extends StatelessWidget {
  const AudioPlayerWidget({
    super.key,
    required this.name,
    required this.url,
    this.sura,
    this.reciterName,
  });

  final String name;
  final String url;
  final SuraEntity? sura;
  final String? reciterName;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: context.h(133),
        minWidth: context.w(390),
      ),
      child: BlocBuilder<AudioPlayerCubit, AudioPlayerState>(
        builder: (context, state) {
          final bool isCurrentStation = state.currentlyPlayingUrl == url;
          final bool isPlaying =
              isCurrentStation && state.playerState == PlayerState.playing;
          final bool showSeekBar =
              isCurrentStation && state.duration > Duration.zero;

          return Container(
            decoration: BoxDecoration(
              color: ColorsManager.gold,
              image: isPlaying
                  ? const DecorationImage(
                      image: AssetImage(ImageAssets.audioOn),
                      fit: BoxFit.fitWidth,
                      alignment: Alignment.bottomCenter,
                    )
                  : const DecorationImage(
                      image: AssetImage(ImageAssets.audioOff),
                      fit: BoxFit.fitWidth,
                      alignment: Alignment.bottomCenter,
                    ),
              borderRadius: context.borderRadius(all: 20),
            ),
            child: Padding(
              padding: context.edgeInsets(all: 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  context.verticalSpace(8),
                  Text(
                    name,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: context.sp(20),
                      fontWeight: FontWeight.bold,
                      color: ColorsManager.black,
                    ),
                  ),
                  context.verticalSpace(8),
                  if (showSeekBar) ...[
                    _AudioSeekBar(
                      position: state.position,
                      duration: state.duration,
                      onSeek: (target) =>
                          context.read<AudioPlayerCubit>().seek(target),
                    ),
                    context.verticalSpace(4),
                  ],
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: () {
                          context.read<AudioPlayerCubit>().playOrPause(
                                url: url,
                                title: name,
                                sura: sura,
                                reciterName: reciterName,
                              );
                        },
                        icon: Icon(
                          isPlaying ? Icons.pause : Icons.play_arrow_rounded,
                          size: context.sp(40),
                        ),
                        color: ColorsManager.black,
                      ),
                      IconButton(
                        onPressed: () {
                          if (isCurrentStation) {
                            context.read<AudioPlayerCubit>().toggleMute();
                          }
                        },
                        icon: Icon(
                          (isCurrentStation && state.isMuted)
                              ? Icons.volume_off_rounded
                              : Icons.volume_up_rounded,
                          size: context.sp(35),
                        ),
                        color: ColorsManager.black,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _AudioSeekBar extends StatefulWidget {
  const _AudioSeekBar({
    required this.position,
    required this.duration,
    required this.onSeek,
  });

  final Duration position;
  final Duration duration;
  final ValueChanged<Duration> onSeek;

  @override
  State<_AudioSeekBar> createState() => _AudioSeekBarState();
}

class _AudioSeekBarState extends State<_AudioSeekBar> {
  double? _dragPositionMs;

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
    final maxMs = widget.duration.inMilliseconds.toDouble();
    final currentMs = (_dragPositionMs ??
            widget.position.inMilliseconds.toDouble())
        .clamp(0.0, maxMs);
    final displayPosition = Duration(milliseconds: currentMs.round());
    final rawRemaining = widget.duration - displayPosition;
    final remaining = rawRemaining.isNegative ? Duration.zero : rawRemaining;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: ColorsManager.black,
              inactiveTrackColor: ColorsManager.black.withValues(alpha: 0.25),
              thumbColor: ColorsManager.black,
              overlayColor: ColorsManager.black.withValues(alpha: 0.12),
              trackHeight: context.h(3),
              thumbShape: RoundSliderThumbShape(
                enabledThumbRadius: context.r(6),
              ),
              overlayShape: RoundSliderOverlayShape(
                overlayRadius: context.r(14),
              ),
            ),
            child: Slider(
              min: 0.0,
              max: maxMs,
              value: currentMs,
              onChangeStart: (value) {
                setState(() => _dragPositionMs = value);
              },
              onChanged: (value) {
                setState(() => _dragPositionMs = value);
              },
              onChangeEnd: (value) {
                widget.onSeek(Duration(milliseconds: value.round()));
                setState(() => _dragPositionMs = null);
              },
            ),
          ),
          Padding(
            padding: context.edgeInsets(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _formatDuration(displayPosition),
                  style: TextStyle(
                    fontSize: context.sp(12),
                    fontWeight: FontWeight.w600,
                    color: ColorsManager.black,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
                Text(
                  '-${_formatDuration(remaining)}',
                  style: TextStyle(
                    fontSize: context.sp(12),
                    fontWeight: FontWeight.w600,
                    color: ColorsManager.black,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
