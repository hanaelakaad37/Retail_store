import 'package:flutter/material.dart';
import 'package:retail_store/core/lib/modules/layout/explore/explore_view.dart';

import 'core/config/theme/app_theme_manager.dart';
import 'core/lib/modules/authentication/signIn/sginin_screen.dart';
import 'core/routes/app_config.dart';
import 'core/routes/app_routes_name.dart';




void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Retail Store',

      debugShowCheckedModeBanner: false,
      theme: AppThemeManager.getTheme(),
      initialRoute: AppRoutesName.welcomeRoute,
onGenerateRoute: RouteConfig.onGenerateRoute,
    );
  }
}
