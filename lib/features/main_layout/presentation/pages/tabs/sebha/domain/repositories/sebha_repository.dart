import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/sebha/domain/entities/praise_entity.dart';

abstract interface class SebhaRepository {
  List<PraiseEntity> getPraises();
  Future<Result<List<PraiseEntity>>> addPraise(String text);
  Future<Result<List<PraiseEntity>>> deletePraise(String text);
}
