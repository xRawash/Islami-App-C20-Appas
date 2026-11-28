import 'package:equatable/equatable.dart';

class PrayerItemEntity extends Equatable {
  final String name;
  final String time;
  final String period;

  const PrayerItemEntity({
    required this.name,
    required this.time,
    required this.period,
  });

  @override
  List<Object?> get props => [name, time, period];
}

class PrayerTimesEntity extends Equatable {
  final String gregorianDate;
  final String weekday;
  final String hijriDate;
  final List<PrayerItemEntity> prayers;

  const PrayerTimesEntity({
    required this.gregorianDate,
    required this.weekday,
    required this.hijriDate,
    required this.prayers,
  });

  int getNearestPrayerIndex() {
    final now = DateTime.now();
    int nearestIndex = 0;
    Duration smallestFutureDiff = const Duration(days: 999);

    for (int i = 0; i < prayers.length; i++) {
      final prayerTime = parsePrayerDateTime(prayers[i], now);
      if (prayerTime != null) {
        final diff = prayerTime.difference(now);
        if (!diff.isNegative && diff < smallestFutureDiff) {
          smallestFutureDiff = diff;
          nearestIndex = i;
        }
      }
    }

    return smallestFutureDiff.inDays < 999 ? nearestIndex : 0;
  }

  ({PrayerItemEntity prayer, Duration remaining})? getNextPrayerCountdown() {
    if (prayers.isEmpty) return null;
    final now = DateTime.now();

    PrayerItemEntity? nextPrayer;
    Duration? smallestDiff;

    for (final prayer in prayers) {
      final prayerTime = parsePrayerDateTime(prayer, now);
      if (prayerTime != null) {
        final diff = prayerTime.difference(now);
        if (!diff.isNegative && (smallestDiff == null || diff < smallestDiff)) {
          smallestDiff = diff;
          nextPrayer = prayer;
        }
      }
    }

    if (nextPrayer != null && smallestDiff != null) {
      return (prayer: nextPrayer, remaining: smallestDiff);
    }

    final tomorrow = now.add(const Duration(days: 1));
    final firstTomorrow = parsePrayerDateTime(prayers.first, tomorrow);
    if (firstTomorrow != null) {
      return (prayer: prayers.first, remaining: firstTomorrow.difference(now));
    }
    return null;
  }

  DateTime? parsePrayerDateTime(
    PrayerItemEntity prayer,
    DateTime referenceDate,
  ) {
    final parts = prayer.time.split(':');
    if (parts.length < 2) return null;
    int hour = int.tryParse(parts[0]) ?? 0;
    final int minute = int.tryParse(parts[1]) ?? 0;

    if (prayer.period == 'PM' && hour < 12) hour += 12;
    if (prayer.period == 'AM' && hour == 12) hour = 0;

    return DateTime(
      referenceDate.year,
      referenceDate.month,
      referenceDate.day,
      hour,
      minute,
    );
  }

  @override
  List<Object?> get props => [gregorianDate, weekday, hijriDate, prayers];
}
