import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/sebha/domain/repositories/sebha_repository.dart';

@lazySingleton
class GetPraisesUseCase implements SyncUseCase<List<String>, NoParams> {
  final SebhaRepository _repository;

  const GetPraisesUseCase(this._repository);

  @override
  List<String> call(NoParams params) => _repository.getPraises();
}
