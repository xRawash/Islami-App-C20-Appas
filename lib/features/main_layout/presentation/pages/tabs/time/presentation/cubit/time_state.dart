import 'package:equatable/equatable.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/entities/azkar_entities.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/entities/prayer_times_entity.dart';

class TimeState extends Equatable {
  final bool isLoading;
  final PrayerTimesEntity? prayerTimes;
  final List<AzkarCategoryEntity> azkarCategories;
  final String? errorMessage;
  final String nextPrayerName;
  final String remainingTimeFormatted;
  final bool isNotificationsMuted;

  const TimeState({
    this.isLoading = true,
    this.prayerTimes,
    this.azkarCategories = const [],
    this.errorMessage,
    this.nextPrayerName = '',
    this.remainingTimeFormatted = '--:--:--',
    this.isNotificationsMuted = false,
  });

  TimeState copyWith({
    bool? isLoading,
    PrayerTimesEntity? prayerTimes,
    List<AzkarCategoryEntity>? azkarCategories,
    String? errorMessage,
    bool clearError = false,
    String? nextPrayerName,
    String? remainingTimeFormatted,
    bool? isNotificationsMuted,
  }) {
    return TimeState(
      isLoading: isLoading ?? this.isLoading,
      prayerTimes: prayerTimes ?? this.prayerTimes,
      azkarCategories: azkarCategories ?? this.azkarCategories,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      nextPrayerName: nextPrayerName ?? this.nextPrayerName,
      remainingTimeFormatted:
          remainingTimeFormatted ?? this.remainingTimeFormatted,
      isNotificationsMuted: isNotificationsMuted ?? this.isNotificationsMuted,
    );
  }

  @override
  List<Object?> get props => [
        isLoading,
        prayerTimes,
        azkarCategories,
        errorMessage,
        nextPrayerName,
        remainingTimeFormatted,
        isNotificationsMuted,
      ];
}
