import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/domain/entities/nav_tab_entity.dart';
import 'package:quran_app_abbas/features/main_layout/domain/repositories/main_layout_repository.dart';

@lazySingleton
class GetNavTabsUseCase implements SyncUseCase<List<NavTabEntity>, NoParams> {
  final MainLayoutRepository _repository;

  const GetNavTabsUseCase(this._repository);

  @override
  List<NavTabEntity> call(NoParams params) => _repository.getNavTabs();
}
