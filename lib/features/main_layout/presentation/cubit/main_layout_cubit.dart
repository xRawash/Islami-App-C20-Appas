import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/usecases/usecase.dart';
import 'package:quran_app_abbas/features/main_layout/domain/usecases/get_nav_tabs_usecase.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/cubit/main_layout_state.dart';

@injectable
class MainLayoutCubit extends Cubit<MainLayoutState> {
  final GetNavTabsUseCase _getNavTabsUseCase;

  MainLayoutCubit(this._getNavTabsUseCase)
      : super(const MainLayoutState(navTabs: [])) {
    _loadNavTabs();
  }

  void _loadNavTabs() {
    final tabs = _getNavTabsUseCase(const NoParams());
    emit(state.copyWith(navTabs: tabs));
  }

  void changeTab(int index) {
    if (index == state.selectedIndex) return;
    emit(state.copyWith(selectedIndex: index));
  }
}
