import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/entities/azkar_entities.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/repositories/time_repository.dart';

@lazySingleton
class GetAzkarCategoriesUseCase
    implements SyncUseCase<List<AzkarCategoryEntity>, NoParams> {
  final TimeRepository _repository;

  const GetAzkarCategoriesUseCase(this._repository);

  @override
  List<AzkarCategoryEntity> call(NoParams params) {
    return _repository.getAzkarCategories();
  }
}
