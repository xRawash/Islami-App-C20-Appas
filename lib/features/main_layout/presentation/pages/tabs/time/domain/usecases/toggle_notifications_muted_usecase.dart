import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/entities/prayer_times_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/repositories/time_repository.dart';

class ToggleNotificationsParams {
  final bool muted;
  final PrayerTimesEntity? prayerTimes;

  const ToggleNotificationsParams({
    required this.muted,
    this.prayerTimes,
  });
}

@lazySingleton
class ToggleNotificationsMutedUseCase
    implements UseCase<void, ToggleNotificationsParams> {
  final TimeRepository _repository;

  const ToggleNotificationsMutedUseCase(this._repository);

  @override
  Future<Result<void>> call(ToggleNotificationsParams params) {
    return _repository.setNotificationsMuted(
      muted: params.muted,
      prayerTimes: params.prayerTimes,
    );
  }
}
