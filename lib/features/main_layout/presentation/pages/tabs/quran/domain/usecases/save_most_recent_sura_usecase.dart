import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/domain/repositories/quran_repository.dart';

@lazySingleton
class SaveMostRecentSuraUseCase implements UseCase<void, String> {
  final QuranRepository _repository;

  const SaveMostRecentSuraUseCase(this._repository);

  @override
  Future<Result<void>> call(String suraIndex) {
    return _repository.saveMostRecentSura(suraIndex);
  }
}
