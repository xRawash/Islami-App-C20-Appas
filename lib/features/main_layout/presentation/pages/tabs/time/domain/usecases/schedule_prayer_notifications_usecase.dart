import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/entities/prayer_times_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/repositories/time_repository.dart';

@lazySingleton
class SchedulePrayerNotificationsUseCase
    implements UseCase<void, PrayerTimesEntity> {
  final TimeRepository _repository;

  const SchedulePrayerNotificationsUseCase(this._repository);

  @override
  Future<Result<void>> call(PrayerTimesEntity prayerTimes) {
    return _repository.schedulePrayerNotifications(prayerTimes);
  }
}
