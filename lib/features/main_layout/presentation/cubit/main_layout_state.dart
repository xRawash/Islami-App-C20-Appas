import 'package:equatable/equatable.dart';
import 'package:quran_app_abbas/features/main_layout/domain/entities/nav_tab_entity.dart';

class MainLayoutState extends Equatable {
  final List<NavTabEntity> navTabs;
  final int selectedIndex;

  const MainLayoutState({
    required this.navTabs,
    this.selectedIndex = 0,
  });

  MainLayoutState copyWith({
    List<NavTabEntity>? navTabs,
    int? selectedIndex,
  }) {
    return MainLayoutState(
      navTabs: navTabs ?? this.navTabs,
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }

  @override
  List<Object?> get props => [navTabs, selectedIndex];
}
