import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/features/main_layout/data/datasources/main_layout_local_datasource.dart';
import 'package:quran_app_abbas/features/main_layout/domain/entities/nav_tab_entity.dart';
import 'package:quran_app_abbas/features/main_layout/domain/repositories/main_layout_repository.dart';

@LazySingleton(as: MainLayoutRepository)
class MainLayoutRepositoryImpl implements MainLayoutRepository {
  final MainLayoutLocalDataSource _localDataSource;

  const MainLayoutRepositoryImpl(this._localDataSource);

  @override
  List<NavTabEntity> getNavTabs() => _localDataSource.getNavTabs();
}
