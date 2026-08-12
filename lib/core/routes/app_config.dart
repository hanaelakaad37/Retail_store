
import 'package:flutter/material.dart';
import 'package:retail_store/core/lib/modules/layout/explore/explore_view.dart';
import 'package:retail_store/core/lib/modules/welcome/welcome.dart';

import '../lib/modules/authentication/signIn/sginin_screen.dart';
import '../lib/modules/authentication/signUp/signup_screen.dart';
import '../lib/modules/layout/home/home_screen.dart';
import '../lib/modules/layout/layout_view.dart';
import 'app_routes_name.dart';

abstract class RouteConfig {

  static Route<dynamic>? onGenerateRoute(RouteSettings setting){
    switch (setting.name){
      case AppRoutesName.welcomeRoute:
        return MaterialPageRoute(builder: ((context) => const Welcome()));
      case AppRoutesName.signInRoute:
        return MaterialPageRoute(builder: ((context) => const SginInScreen()));
      case AppRoutesName.signUpRoute:
        return MaterialPageRoute(builder: ((context) => const SignupScreen()));
      case AppRoutesName.layoutRoute:
        return MaterialPageRoute(builder: ((context) => const LayoutView()));
      case AppRoutesName.homeScreenRoute:
        return MaterialPageRoute(builder: ((context) => const HomeScreen()));
      case AppRoutesName.exploreViewRoute:
        return MaterialPageRoute(builder: ((context) => const ExploreView()));


      default:
        return null;
    }
  }
}