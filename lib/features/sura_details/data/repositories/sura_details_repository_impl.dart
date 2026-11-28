import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/error/failures.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/sura_details/data/datasources/sura_details_local_datasource.dart';
import 'package:quran_app_abbas/features/sura_details/domain/repositories/sura_details_repository.dart';

@LazySingleton(as: SuraDetailsRepository)
class SuraDetailsRepositoryImpl implements SuraDetailsRepository {
  final SuraDetailsLocalDataSource _localDataSource;

  const SuraDetailsRepositoryImpl(this._localDataSource);

  @override
  Future<Result<List<String>>> loadSuraVerses(String suraIndex) async {
    try {
      final verses = await _localDataSource.loadSuraVerses(suraIndex);
      return Success(verses);
    } catch (e) {
      return Error(CacheFailure(e.toString()));
    }
  }
}
