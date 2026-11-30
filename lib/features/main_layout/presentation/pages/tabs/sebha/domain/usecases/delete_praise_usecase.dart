import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/sebha/domain/entities/praise_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/sebha/domain/repositories/sebha_repository.dart';

@lazySingleton
class DeletePraiseUseCase implements UseCase<List<PraiseEntity>, String> {
  final SebhaRepository _repository;

  const DeletePraiseUseCase(this._repository);

  @override
  Future<Result<List<PraiseEntity>>> call(String text) {
    return _repository.deletePraise(text);
  }
}
