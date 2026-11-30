import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/error/failures.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/sebha/data/datasources/sebha_local_datasource.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/sebha/domain/entities/praise_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/sebha/domain/repositories/sebha_repository.dart';

@LazySingleton(as: SebhaRepository)
class SebhaRepositoryImpl implements SebhaRepository {
  final SebhaLocalDataSource _localDataSource;

  const SebhaRepositoryImpl(this._localDataSource);

  @override
  List<PraiseEntity> getPraises() => _localDataSource.getPraises();

  @override
  Future<Result<List<PraiseEntity>>> addPraise(String text) async {
    try {
      final updated = await _localDataSource.addCustomPraise(text);
      return Success(updated);
    } catch (e) {
      return Error(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Result<List<PraiseEntity>>> deletePraise(String text) async {
    try {
      final updated = await _localDataSource.deleteCustomPraise(text);
      return Success(updated);
    } catch (e) {
      return Error(CacheFailure(e.toString()));
    }
  }
}
