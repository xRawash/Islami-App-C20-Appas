import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/domain/entities/sura_entity.dart';

abstract interface class QuranRepository {
  List<SuraEntity> getAllSuras();
  Future<Result<List<SuraEntity>>> getMostRecentSuras();
  Future<Result<void>> saveMostRecentSura(String suraIndex);
}
