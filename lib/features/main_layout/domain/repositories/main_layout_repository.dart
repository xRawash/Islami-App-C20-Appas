import 'package:quran_app_abbas/features/main_layout/domain/entities/nav_tab_entity.dart';

abstract interface class MainLayoutRepository {
  List<NavTabEntity> getNavTabs();
}
