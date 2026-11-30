import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/entities/prayer_times_entity.dart';

class PrayerTimesCard extends StatelessWidget {
  const PrayerTimesCard({
    super.key,
    required this.isLoading,
    required this.prayerTimes,
    required this.remainingTimeFormatted,
    required this.isNotificationsMuted,
    required this.onToggleMute,
  });

  final bool isLoading;
  final PrayerTimesEntity? prayerTimes;
  final String remainingTimeFormatted;
  final bool isNotificationsMuted;
  final VoidCallback onToggleMute;

  static const Color _bronzeBg = Color(0xFF856B3F);

  String _formatDateTwoLines(String date) {
    return date.replaceFirst(', ', ',\n');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: _bronzeBg,
        borderRadius: context.borderRadius(all: 40),
      ),
      child: isLoading
          ? SizedBox(
              height: context.h(260),
              child: const Center(
                child: CircularProgressIndicator(color: ColorsManager.gold),
              ),
            )
          : CustomPaint(
              painter: _PrayerCardGoldPainter(
                goldColor: ColorsManager.gold,
                shoulderY: context.h(86),
                shoulderRadius: context.r(30),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: context.h(92),
                    child: Padding(
                      padding: context.edgeInsets(horizontal: 20, top: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 3,
                            child: Padding(
                              padding: context.edgeInsets(top: 6),
                              child: Text(
                                _formatDateTwoLines(
                                  prayerTimes?.gregorianDate ?? "",
                                ),
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: context.sp(17),
                                  height: 1.3,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 4,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  "Pray Time",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: ColorsManager.black
                                        .withValues(alpha: 0.72),
                                    fontWeight: FontWeight.bold,
                                    fontSize: context.sp(21),
                                  ),
                                ),
                                context.verticalSpace(4),
                                Text(
                                  prayerTimes?.weekday ?? "",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: ColorsManager.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: context.sp(22),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: Padding(
                              padding: context.edgeInsets(top: 6),
                              child: Text(
                                _formatDateTwoLines(
                                  prayerTimes?.hijriDate ?? "",
                                ),
                                textAlign: TextAlign.end,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: context.sp(17),
                                  height: 1.3,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (prayerTimes != null) ...[
                    context.verticalSpace(12),
                    CarouselSlider.builder(
                      itemCount: prayerTimes!.prayers.length,
                      itemBuilder: (context, index, realIndex) {
                        final prayer = prayerTimes!.prayers[index];

                        return Container(
                          width: context.w(118),
                          padding: context.edgeInsets(
                            vertical: 10,
                            horizontal: 8,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: context.borderRadius(all: 22),
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFF202020),
                                Color(0xFFB19768),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          child: Center(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    prayer.name,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: context.sp(17),
                                    ),
                                  ),
                                  context.verticalSpace(4),
                                  Text(
                                    prayer.time,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: context.sp(28),
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  context.verticalSpace(4),
                                  Text(
                                    prayer.period,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: context.sp(17),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                      options: CarouselOptions(
                        initialPage: prayerTimes!.getNearestPrayerIndex(),
                        height: context.h(152),
                        viewportFraction: 0.32,
                        enlargeFactor: 0.25,
                        enableInfiniteScroll: false,
                        enlargeCenterPage: true,
                        autoPlayAnimationDuration:
                            const Duration(milliseconds: 300),
                      ),
                    ),
                    context.verticalSpace(12),
                    Padding(
                      padding: context.edgeInsets(
                        left: 20,
                        right: 16,
                        bottom: 14,
                      ),
                      child: SizedBox(
                        height: context.h(40),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                style: TextStyle(
                                  fontSize: context.sp(18),
                                  fontWeight: FontWeight.bold,
                                ),
                                children: [
                                  TextSpan(
                                    text: "Next Pray - ",
                                    style: TextStyle(
                                      color: ColorsManager.black
                                          .withValues(alpha: 0.72),
                                    ),
                                  ),
                                  TextSpan(
                                    text: remainingTimeFormatted,
                                    style: const TextStyle(
                                      color: ColorsManager.black,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: IconButton(
                                onPressed: onToggleMute,
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(),
                                tooltip: isNotificationsMuted
                                    ? "Unmute prayer notifications"
                                    : "Mute prayer notifications",
                                icon: Icon(
                                  isNotificationsMuted
                                      ? Icons.volume_off_rounded
                                      : Icons.volume_up_rounded,
                                  color: ColorsManager.black,
                                  size: context.sp(28),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
    );
  }
}

class _PrayerCardGoldPainter extends CustomPainter {
  final Color goldColor;
  final double shoulderY;
  final double shoulderRadius;

  const _PrayerCardGoldPainter({
    required this.goldColor,
    required this.shoulderY,
    required this.shoulderRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final r = shoulderRadius.clamp(0.0, shoulderY);

    final paint = Paint()
      ..color = goldColor
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(0, h)
      ..lineTo(0, shoulderY + r)
      ..quadraticBezierTo(0, shoulderY, r, shoulderY)
      ..lineTo(w * 0.14, shoulderY)
      ..cubicTo(
        w * 0.28,
        shoulderY,
        w * 0.25,
        0,
        w * 0.35,
        0,
      )
      ..lineTo(w * 0.65, 0)
      ..cubicTo(
        w * 0.75,
        0,
        w * 0.72,
        shoulderY,
        w * 0.86,
        shoulderY,
      )
      ..lineTo(w - r, shoulderY)
      ..quadraticBezierTo(w, shoulderY, w, shoulderY + r)
      ..lineTo(w, h)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _PrayerCardGoldPainter oldDelegate) {
    return oldDelegate.goldColor != goldColor ||
        oldDelegate.shoulderY != shoulderY ||
        oldDelegate.shoulderRadius != shoulderRadius;
  }
}
