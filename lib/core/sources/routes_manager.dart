import 'package:flutter/cupertino.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/main_layout.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/hadith/presentation/pages/hadith_details_screen.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/time/presentation/pages/azkar_screen.dart';
import 'package:quran_app_abbas/features/onboarding_screen/presentation/pages/onboarding_screen.dart';
import 'package:quran_app_abbas/features/sura_details/presentation/pages/sura_details_screen.dart';

abstract class RoutesManager {
  static const String mainLayout = '/mainLayout';
  static const String suraDetailsScreen = '/suraDetailsScreen';
  static const String hadithDetailsScreen = '/hadithDetailsScreen';
  static const String onboardingScreen = '/onboardingScreen';
  static const String azkarScreen = 'azkarScreen';

  static Map<String, WidgetBuilder> routes = {
    mainLayout: (context) => const MainLayout(),
    suraDetailsScreen: (context) => const SuraDetailsScreen(),
    hadithDetailsScreen: (_) => const HadithDetailsScreen(),
    onboardingScreen: (_) => const OnboardingScreen(),
    azkarScreen: (_) => const AzkarScreen(),
  };

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    final WidgetBuilder? builder = routes[settings.name];
    if (builder != null) {
      return PageRouteBuilder(
        settings: settings,
        pageBuilder: (context, animation, secondaryAnimation) =>
            builder(context),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 300),
      );
    }
    return null;
  }
}
