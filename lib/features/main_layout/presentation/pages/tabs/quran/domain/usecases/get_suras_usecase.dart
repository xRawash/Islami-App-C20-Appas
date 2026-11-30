import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/domain/entities/sura_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/domain/repositories/quran_repository.dart';

@lazySingleton
class GetSurasUseCase implements SyncUseCase<List<SuraEntity>, NoParams> {
  final QuranRepository _repository;

  const GetSurasUseCase(this._repository);

  @override
  List<SuraEntity> call(NoParams params) => _repository.getAllSuras();
}
