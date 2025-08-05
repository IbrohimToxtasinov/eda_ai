import 'dart:io';

import 'package:eda_ai/screens/splash/splash_screen.dart';
import 'package:eda_ai/screens/tab_box/home/home_screen.dart';
import 'package:eda_ai/screens/tab_box/settings/settings_screen.dart';
import 'package:eda_ai/screens/tab_box/tab_box.dart';
import 'package:eda_ai/screens/tab_box/upload_image_and_check/upload_image_and_check_screen.dart';
import 'package:flutter/material.dart';

class AppRouterNames {
  static const String splashRoute = '/';
  static const String tabBoxRoute = "/tab_box";
  static const String homeRoute = "/home";
  static const String settingsRoute = "/settings";
  static const String uploadImageAndCheckRoute = "/upload_image_and_check";
}

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRouterNames.splashRoute:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case AppRouterNames.tabBoxRoute:
        return MaterialPageRoute(builder: (_) => const TabBox());
      case AppRouterNames.homeRoute:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case AppRouterNames.settingsRoute:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
      case AppRouterNames.uploadImageAndCheckRoute:
        return MaterialPageRoute(
          builder:
              (_) => UploadImageAndCheckScreen(
                imageFile: settings.arguments as File,
              ),
        );
      default:
        return MaterialPageRoute(
          builder: (_) {
            return Scaffold(
              body: Center(
                child: Text('No route defined for ${settings.name}'),
              ),
            );
          },
        );
    }
  }
}
