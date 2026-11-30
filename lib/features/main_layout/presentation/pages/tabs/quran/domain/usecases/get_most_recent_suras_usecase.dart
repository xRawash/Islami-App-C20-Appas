import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/domain/entities/sura_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/domain/repositories/quran_repository.dart';

@lazySingleton
class GetMostRecentSurasUseCase
    implements UseCase<List<SuraEntity>, NoParams> {
  final QuranRepository _repository;

  const GetMostRecentSurasUseCase(this._repository);

  @override
  Future<Result<List<SuraEntity>>> call(NoParams params) {
    return _repository.getMostRecentSuras();
  }
}
