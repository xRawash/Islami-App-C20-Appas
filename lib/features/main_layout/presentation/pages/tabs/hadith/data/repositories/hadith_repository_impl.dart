import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/error/failures.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/hadith/data/datasources/hadith_local_datasource.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/hadith/domain/entities/hadith_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/hadith/domain/repositories/hadith_repository.dart';

@LazySingleton(as: HadithRepository)
class HadithRepositoryImpl implements HadithRepository {
  final HadithLocalDataSource _localDataSource;

  const HadithRepositoryImpl(this._localDataSource);

  @override
  Future<Result<HadithEntity>> loadHadith(int index) async {
    try {
      final hadith = await _localDataSource.loadHadith(index);
      return Success(hadith);
    } catch (e) {
      return Error(CacheFailure(e.toString()));
    }
  }
}
