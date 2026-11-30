import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/sebha/domain/entities/praise_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/sebha/domain/repositories/sebha_repository.dart';

@lazySingleton
class GetPraisesUseCase implements SyncUseCase<List<PraiseEntity>, NoParams> {
  final SebhaRepository _repository;

  const GetPraisesUseCase(this._repository);

  @override
  List<PraiseEntity> call(NoParams params) => _repository.getPraises();
}
