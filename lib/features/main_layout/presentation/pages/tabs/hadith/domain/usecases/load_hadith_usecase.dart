import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/hadith/domain/entities/hadith_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/hadith/domain/repositories/hadith_repository.dart';

@lazySingleton
class LoadHadithUseCase implements UseCase<HadithEntity, int> {
  final HadithRepository _repository;

  const LoadHadithUseCase(this._repository);

  @override
  Future<Result<HadithEntity>> call(int index) {
    return _repository.loadHadith(index);
  }
}
