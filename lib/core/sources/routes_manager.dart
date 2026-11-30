import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/main_layout.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/hadith/presentation/pages/hadith_details_screen.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/presentation/cubit/audio_player_cubit.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/radio/presentation/widgets/mini_audio_player_bar.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/presentation/pages/azkar_screen.dart';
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
      final bool showMiniPlayer =
          settings.name != mainLayout && settings.name != onboardingScreen;
      return PageRouteBuilder(
        settings: settings,
        pageBuilder: (context, animation, secondaryAnimation) {
          final page = builder(context);
          if (!showMiniPlayer) return page;
          return Column(
            children: [
              Expanded(child: page),
              MiniAudioPlayerBar(
                useBottomSafeArea: true,
                onTap: () {
                  context.read<AudioPlayerCubit>().requestNavigateToPlayer();
                  Navigator.of(context).popUntil(
                    (route) =>
                        route.isFirst ||
                        route.settings.name == RoutesManager.mainLayout,
                  );
                },
              ),
            ],
          );
        },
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
