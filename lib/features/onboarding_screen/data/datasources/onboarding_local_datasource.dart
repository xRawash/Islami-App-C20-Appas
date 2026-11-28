import 'package:injectable/injectable.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';
import 'package:quran_app_abbas/features/onboarding_screen/domain/entities/onboarding_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract interface class OnboardingLocalDataSource {
  List<OnboardingEntity> getOnboardingPages();
  Future<void> saveOnboardingCompleted();
}

@LazySingleton(as: OnboardingLocalDataSource)
class OnboardingLocalDataSourceImpl implements OnboardingLocalDataSource {
  static const String _onboardingKey = 'is finished onboarding';
  final SharedPreferences _prefs;

  const OnboardingLocalDataSourceImpl(this._prefs);

  @override
  List<OnboardingEntity> getOnboardingPages() {
    return const [
      OnboardingEntity(
        imagePath: ImageAssets.onboardingPage1,
        description: "Welcome To Islmi App",
      ),
      OnboardingEntity(
        imagePath: ImageAssets.onboardingPage2,
        label: "Welcome To Islami",
        description: "We Are Very Excited To Have You In Our Community",
      ),
      OnboardingEntity(
        imagePath: ImageAssets.onboardingPage3,
        label: "Reading the Quran",
        description: "Read, and your Lord is the Most Generous",
      ),
      OnboardingEntity(
        imagePath: ImageAssets.onboardingPage4,
        label: "Bearish",
        description: "Praise the name of your Lord, the Most High",
      ),
      OnboardingEntity(
        imagePath: ImageAssets.onboardingPage5,
        label: "Holy Quran Radio",
        description:
            "You can listen to the Holy Quran Radio through the application for free and easily",
      ),
    ];
  }

  @override
  Future<void> saveOnboardingCompleted() async {
    await _prefs.setBool(_onboardingKey, true);
  }
}
