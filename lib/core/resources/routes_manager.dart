import 'package:flutter/material.dart';
import '../../features/hire/presentation/screens/hire_packages_screen.dart';

import '../../features/authentication/presentation/screens/auth_screen.dart';
import '../../features/authentication/presentation/screens/guest_screen.dart';
import '../../features/authentication/presentation/screens/login_screen.dart';
import '../../features/authentication/presentation/screens/register_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/onboarding/presentation/screens/on_boarding_screen.dart';
import '../../features/recruitment/presentation/screens/nationalities_screen.dart';

import '../../features/recruitment/presentation/screens/recruitment_success_screen.dart';
import '../../features/recruitment/presentation/screens/recruitment_type_screen.dart';
import '../../features/splash/presentation/screen/splash_screen.dart';
import '../utils/enums.dart';
import 'constants_manager.dart';

class Routes {
  static const String splashRoute = "/";
  static const String onBoardingRoute = "/onBoarding";
  static const String authScreenRoute = "/authScreen";
  static const String loginScreenRoute = "/loginScreen";
  static const String registerScreenRoute = "/registerScreen";
  static const String homeScreenRoute = "/homeScreen";
  static const String guestScreen = "/guestScreen";
  static const String nationalitiesScreenRoute = "/nationalitiesScreen";
  static const String recruitmentType = "/recruitmentType";

  static const String recruitmentSuccesstRoute = "/recruitmentSucessScreen";
  static const String hirePackageRoute = "/hirePackageRoute";
}

class RouteGenerator {
  static Route<dynamic> getRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.splashRoute:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case Routes.onBoardingRoute:
        return MaterialPageRoute(builder: (_) => const OnBoardingScreen());
      case Routes.authScreenRoute:
        return MaterialPageRoute(builder: (_) => const AuthScreen());
      case Routes.loginScreenRoute:
        return MaterialPageRoute(builder: (_) => LoginScreen());
      case Routes.registerScreenRoute:
        return MaterialPageRoute(builder: (_) => RegisterScreen());
      case Routes.homeScreenRoute:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case Routes.guestScreen:
        return MaterialPageRoute(builder: (_) => const GuestScreen());
      case Routes.recruitmentType:
        return MaterialPageRoute(builder: (_) => const RecruitmentTypeScreen());
      case Routes.nationalitiesScreenRoute:
        return MaterialPageRoute(builder: (_) => const NationalitiesScreen());

      case Routes.hirePackageRoute:
        return MaterialPageRoute(
            builder: (_) => const HirePackagesScreen(
                  serviceType: ServiceType.hire,
                ));
      case Routes.recruitmentSuccesstRoute:
        return MaterialPageRoute(
            builder: (_) => const RecruitmentSuccessScreen());
      // case Routes.recruitmentSubmitionRoute:
      //   return MaterialPageRoute(builder: (_) => RecruitmentSubmitionScreen());

      default:
        return unDefinedRoute();
    }
  }

  static Route<dynamic> unDefinedRoute() {
    return MaterialPageRoute(
        builder: (_) => Scaffold(
              appBar: AppBar(
                title: const Text(AppConstants.noRouteFound),
              ),
              body: const Center(child: Text(AppConstants.noRouteFound)),
            ));
  }
}
