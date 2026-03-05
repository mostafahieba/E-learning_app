import 'package:e_learning_app/core/routing/routes.dart';
import 'package:e_learning_app/features/auth/persentation/screens/login_screen.dart';
import 'package:e_learning_app/features/auth/persentation/screens/signUp_screen.dart';
import 'package:e_learning_app/features/course_details/persentation/screens/course_details_screen.dart';
import 'package:e_learning_app/features/home/data/models/course_model.dart';
import 'package:e_learning_app/features/home/persentation/screens/homescreen.dart';

import 'package:flutter/material.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.signUpScreen:
        return MaterialPageRoute(
          builder: (context) {
            return SignUpScreen();
          },
        );

      case AppRoutes.loginScreen:
        return MaterialPageRoute(
          builder: (context) {
            return LoginScreen();
          },
        );

      case AppRoutes.homescreen:
        return MaterialPageRoute(
          builder: (context) {
            return Homescreen();
          },
        );

      case AppRoutes.courseDetailsScreen:
        final course =settings.arguments as CourseModel;
        return MaterialPageRoute(
          builder: (context) {
            return CourseDetailsScreen(course: course ,);
          },
        );

      default:
        return MaterialPageRoute(
          builder: (context) {
            return Scaffold(
              body: Text('no route default for ${settings.name}'),
            );
          },
        );
    }
  }
}
