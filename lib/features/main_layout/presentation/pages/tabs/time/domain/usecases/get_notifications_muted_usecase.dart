import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/repositories/time_repository.dart';

@lazySingleton
class GetNotificationsMutedUseCase implements SyncUseCase<bool, NoParams> {
  final TimeRepository _repository;

  const GetNotificationsMutedUseCase(this._repository);

  @override
  bool call(NoParams params) => _repository.isNotificationsMuted();
}
