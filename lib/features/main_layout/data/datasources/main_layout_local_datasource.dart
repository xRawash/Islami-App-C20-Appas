import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';
import 'package:quran_app_abbas/features/main_layout/domain/entities/nav_tab_entity.dart';

abstract interface class MainLayoutLocalDataSource {
  List<NavTabEntity> getNavTabs();
}

@LazySingleton(as: MainLayoutLocalDataSource)
class MainLayoutLocalDataSourceImpl implements MainLayoutLocalDataSource {
  const MainLayoutLocalDataSourceImpl();

  @override
  List<NavTabEntity> getNavTabs() {
    return const [
      NavTabEntity(label: "Quran", iconPath: IconAssets.quran),
      NavTabEntity(label: "Hadith", iconPath: IconAssets.hadith),
      NavTabEntity(label: "Sebha", iconPath: IconAssets.sebha),
      NavTabEntity(label: "Radio", iconPath: IconAssets.radio),
      NavTabEntity(label: "Time", iconPath: IconAssets.time),
    ];
  }
}
