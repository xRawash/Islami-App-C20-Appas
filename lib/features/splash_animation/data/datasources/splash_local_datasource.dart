import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract interface class SplashLocalDataSource {
  Future<bool> getOnboardingStatus();
}

@LazySingleton(as: SplashLocalDataSource)
class SplashLocalDataSourceImpl implements SplashLocalDataSource {
  static const String _onboardingKey = 'is finished onboarding';
  final SharedPreferences _prefs;

  const SplashLocalDataSourceImpl(this._prefs);

  @override
  Future<bool> getOnboardingStatus() async {
    return _prefs.getBool(_onboardingKey) ?? false;
  }
}
