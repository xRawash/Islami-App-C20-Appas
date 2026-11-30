import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/entities/prayer_times_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/repositories/time_repository.dart';

@lazySingleton
class GetPrayerTimesUseCase implements UseCase<PrayerTimesEntity, NoParams> {
  final TimeRepository _repository;

  const GetPrayerTimesUseCase(this._repository);

  @override
  Future<Result<PrayerTimesEntity>> call(NoParams params) {
    return _repository.getPrayerTimes();
  }
}
