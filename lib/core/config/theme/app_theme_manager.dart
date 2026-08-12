import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_colors.dart';

abstract class AppThemeManager {


  static  ThemeData getTheme()=>ThemeData(
    primaryColor: AppColors.brown,
    scaffoldBackgroundColor: AppColors.white,


    appBarTheme: AppBarTheme(

      elevation: 0,
      backgroundColor: Colors.transparent,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarBrightness: Brightness.light
      ),
    ),


    textTheme: TextTheme(
      headlineSmall: TextStyle(
          fontFamily: 'ABeeZee',
          fontSize: 24,
          fontWeight: FontWeight.w400,
          color: AppColors.brown
      ),
      titleLarge: TextStyle(
        fontFamily: 'ABeeZee',
        fontSize: 20,
        fontWeight: FontWeight.w400,
          color: AppColors.brown
      ),

      titleMedium: TextStyle(
          fontFamily: 'ABeeZee',
          fontSize: 18,
          fontWeight: FontWeight.w400,
          color: AppColors.brown
      ),

      bodyLarge: TextStyle(
          fontFamily: 'ABeeZee',
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: AppColors.brown
      ),
      labelLarge: TextStyle(
          fontFamily: 'ABeeZee',
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: AppColors.brown
      ),



    )
  );
}