import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/hadith/domain/entities/hadith_entity.dart';

abstract interface class HadithRepository {
  Future<Result<HadithEntity>> loadHadith(int index);
}
