import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/sura_details/domain/repositories/sura_details_repository.dart';

@lazySingleton
class LoadSuraVersesUseCase implements UseCase<List<String>, String> {
  final SuraDetailsRepository _repository;

  const LoadSuraVersesUseCase(this._repository);

  @override
  Future<Result<List<String>>> call(String suraIndex) {
    return _repository.loadSuraVerses(suraIndex);
  }
}
