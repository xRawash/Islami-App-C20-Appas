import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/error/failures.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/data/datasources/quran_local_datasource.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/domain/entities/sura_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/domain/repositories/quran_repository.dart';

@LazySingleton(as: QuranRepository)
class QuranRepositoryImpl implements QuranRepository {
  final QuranLocalDataSource _localDataSource;

  const QuranRepositoryImpl(this._localDataSource);

  @override
  List<SuraEntity> getAllSuras() {
    return _localDataSource.getAllSuras();
  }

  @override
  Future<Result<List<SuraEntity>>> getMostRecentSuras() async {
    try {
      final suras = await _localDataSource.getMostRecentSuras();
      return Success(suras);
    } catch (e) {
      return Error(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Result<void>> saveMostRecentSura(String suraIndex) async {
    try {
      await _localDataSource.saveSuraIndex(suraIndex);
      return const Success(null);
    } catch (e) {
      return Error(CacheFailure(e.toString()));
    }
  }
}
