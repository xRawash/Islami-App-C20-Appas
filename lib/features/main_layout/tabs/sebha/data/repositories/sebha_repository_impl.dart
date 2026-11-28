import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/sebha/data/datasources/sebha_local_datasource.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/sebha/domain/repositories/sebha_repository.dart';

@LazySingleton(as: SebhaRepository)
class SebhaRepositoryImpl implements SebhaRepository {
  final SebhaLocalDataSource _localDataSource;

  const SebhaRepositoryImpl(this._localDataSource);

  @override
  List<String> getPraises() => _localDataSource.getPraises();
}
