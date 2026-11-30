import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/entities/azkar_entities.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/repositories/time_repository.dart';

@lazySingleton
class LoadAzkarUseCase implements UseCase<List<AzkarItemEntity>, String> {
  final TimeRepository _repository;

  const LoadAzkarUseCase(this._repository);

  @override
  Future<Result<List<AzkarItemEntity>>> call(String azkarId) {
    return _repository.loadAzkar(azkarId);
  }
}
