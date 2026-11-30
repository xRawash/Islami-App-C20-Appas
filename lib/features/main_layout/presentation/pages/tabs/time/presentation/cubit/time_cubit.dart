import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/entities/prayer_times_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/usecases/get_azkar_categories_usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/usecases/get_notifications_muted_usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/usecases/get_prayer_times_usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/usecases/schedule_prayer_notifications_usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/usecases/toggle_notifications_muted_usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/presentation/cubit/time_state.dart';

@injectable
class TimeCubit extends Cubit<TimeState> {
  final GetPrayerTimesUseCase _getPrayerTimesUseCase;
  final GetAzkarCategoriesUseCase _getAzkarCategoriesUseCase;
  final GetNotificationsMutedUseCase _getNotificationsMutedUseCase;
  final ToggleNotificationsMutedUseCase _toggleNotificationsMutedUseCase;
  final SchedulePrayerNotificationsUseCase _schedulePrayerNotificationsUseCase;

  Timer? _countdownTimer;

  TimeCubit(
    this._getPrayerTimesUseCase,
    this._getAzkarCategoriesUseCase,
    this._getNotificationsMutedUseCase,
    this._toggleNotificationsMutedUseCase,
    this._schedulePrayerNotificationsUseCase,
  ) : super(const TimeState());

  Future<void> init() async {
    final categories = _getAzkarCategoriesUseCase(const NoParams());
    final isMuted = _getNotificationsMutedUseCase(const NoParams());
    emit(
      state.copyWith(
        azkarCategories: categories,
        isNotificationsMuted: isMuted,
        isLoading: true,
      ),
    );

    final result = await _getPrayerTimesUseCase(const NoParams());
    if (isClosed) return;
    result.fold(
      onFailure: (failure) => emit(
        state.copyWith(isLoading: false, errorMessage: failure.message),
      ),
      onSuccess: (prayerTimes) {
        emit(
          state.copyWith(
            isLoading: false,
            prayerTimes: prayerTimes,
            clearError: true,
          ),
        );
        _startCountdown(prayerTimes);
        if (!isMuted) {
          _schedulePrayerNotificationsUseCase(prayerTimes);
        }
      },
    );
  }

  void _startCountdown(PrayerTimesEntity prayerTimes) {
    _countdownTimer?.cancel();
    _updateCountdown(prayerTimes);
    _countdownTimer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => _updateCountdown(prayerTimes),
    );
  }

  void _updateCountdown(PrayerTimesEntity prayerTimes) {
    if (isClosed) return;
    final countdown = prayerTimes.getNextPrayerCountdown();
    if (countdown == null) return;

    final remaining = countdown.remaining;
    final hours = remaining.inHours.toString().padLeft(2, '0');
    final minutes = (remaining.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (remaining.inSeconds % 60).toString().padLeft(2, '0');

    emit(
      state.copyWith(
        nextPrayerName: countdown.prayer.name,
        remainingTimeFormatted: '$hours:$minutes:$seconds',
      ),
    );
  }

  Future<void> toggleNotificationsMute() async {
    final nextMuted = !state.isNotificationsMuted;
    emit(state.copyWith(isNotificationsMuted: nextMuted));
    await _toggleNotificationsMutedUseCase(
      ToggleNotificationsParams(
        muted: nextMuted,
        prayerTimes: state.prayerTimes,
      ),
    );
  }

  @override
  Future<void> close() {
    _countdownTimer?.cancel();
    return super.close();
  }
}
