import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:quran_app_abbas/config/theme/theme_manager.dart';
import 'package:quran_app_abbas/core/prefs_manager/prefs_manager.dart';
import 'package:quran_app_abbas/core/sources/routes_manager.dart';
import 'package:quran_app_abbas/features/splash_animation/splash_screen.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrefsManager.init();
  final isFinishedOnboarding = await PrefsManager.getOnboardingStatus();
  runApp(Islami(isFinishedOnboarding: isFinishedOnboarding));
}

class Islami extends StatelessWidget {
  final bool isFinishedOnboarding;

  const Islami({super.key, required this.isFinishedOnboarding});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilPlusInit(
      designSize: const Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      autoRebuild: false,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          navigatorKey: navigatorKey,
          theme: ThemeManager.light,
          darkTheme: ThemeManager.dark,
          themeMode: ThemeMode.system,
          onGenerateRoute: RoutesManager.onGenerateRoute,
          home: SplashScreen(
            onFinished: () => navigatorKey.currentState?.pushReplacementNamed(
              isFinishedOnboarding
                  ? RoutesManager.mainLayout
                  : RoutesManager.onboardingScreen,
            ),
          ),
        );
      },
    );
  }
}