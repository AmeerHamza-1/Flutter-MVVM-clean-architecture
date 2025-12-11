import 'package:flutter/material.dart';
import 'package:proj_using_mvvm/utils/routes/routes_name.dart';
import 'package:proj_using_mvvm/view/home_view.dart';
import 'package:proj_using_mvvm/view/login_view.dart';
import 'package:proj_using_mvvm/view/signup_view.dart';
import 'package:proj_using_mvvm/view/splash_view.dart';

class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RoutesName.splash:
        return MaterialPageRoute(
            builder: (BuildContext context) => const SplashView());
      case RoutesName.home:
        return MaterialPageRoute(
            builder: (BuildContext context) => const HomeView());
      case RoutesName.login:
        return MaterialPageRoute(
            builder: (BuildContext context) => const LoginView());
      case RoutesName.signUp:
        return MaterialPageRoute(
            builder: (BuildContext context) => const SignupView());
      default:
        return MaterialPageRoute(builder: (_) {
          return const Scaffold(
            body: Center(
              child: Text("No routes"),
            ),
          );
        });
    }
  }
}
