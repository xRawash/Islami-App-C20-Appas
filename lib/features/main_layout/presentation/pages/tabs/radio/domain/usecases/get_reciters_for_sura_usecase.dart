import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/domain/entities/reciter_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/domain/repositories/radio_repository.dart';

@lazySingleton
class GetRecitersForSuraUseCase implements UseCase<List<ReciterEntity>, int> {
  final RadioRepository _repository;

  const GetRecitersForSuraUseCase(this._repository);

  @override
  Future<Result<List<ReciterEntity>>> call(int suraIndex) {
    return _repository.getRecitersForSura(suraIndex);
  }
}
