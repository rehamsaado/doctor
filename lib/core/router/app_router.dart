import 'package:flutter/material.dart';
import 'package:doctor/features/auth/presentation/screens/login_screen.dart';
import 'package:doctor/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:doctor/features/home/peresentation/screens/home_screen.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import '../../features/splash/presentation/screens/onboarding_screen_one.dart';
import '../../features/splash/presentation/screens/onboarding_screen_two.dart';
import '../../features/splash/presentation/screens/onboarding_screen_three.dart';
import '../../features/splash/presentation/screens/choose_role_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String onboardingOne = '/onboarding-one';
  static const String onboardingTwo = '/onboarding-two';
  static const String onboardingThree = '/onboarding-three';
  static const String chooseRole = '/choose-role';
  static const String loginPage = '/login-page';
  static const String signUpPage = '/sign-up-page';
  static const String homeScreen = '/home-screen';
}

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case AppRoutes.onboardingOne:
        return MaterialPageRoute(builder: (_) => const OnboardingScreenOne());

      case AppRoutes.onboardingTwo:
        return MaterialPageRoute(builder: (_) => const OnboardingScreenTwo());

      case AppRoutes.onboardingThree:
        return MaterialPageRoute(builder: (_) => const OnboardingScreenThree());

      case AppRoutes.chooseRole:
        return MaterialPageRoute(builder: (_) => const ChooseRoleScreen());

      case AppRoutes.loginPage:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case AppRoutes.signUpPage:
        return MaterialPageRoute(builder: (_) => const SignUpScreen());

      case AppRoutes.homeScreen:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}