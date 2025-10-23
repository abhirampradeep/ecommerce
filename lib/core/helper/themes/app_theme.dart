import 'package:ecommerce/core/helper/themes/app_color_theme.dart';
import 'package:flutter/material.dart';


class AppTextStyles {
  static const xLarge = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 35,
    fontWeight: FontWeight.w700,
    height: 1.2,
  );

  static const xRegular = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 20,
    fontWeight: FontWeight.w500,
    height: 1.2,
  );

  static const regularBody = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );

  static const sBody = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 14,
    fontWeight: FontWeight.w400,
  );

  static const sBodyBold = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );

  static const xsBody = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 12,
    fontWeight: FontWeight.w400,
  );

  static const xxsBody = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 10,
    fontWeight: FontWeight.w400,
  );

  static const xxxsBody = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 8,
    fontWeight: FontWeight.w400,
  );

  static const mediumHeader = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );
}

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: appColorExtensionLight.brandColor1,
    scaffoldBackgroundColor: appColorExtensionLight.mainBackgroundGrey,
    fontFamily: 'Poppins',
    textTheme: const TextTheme(
      displayLarge: AppTextStyles.xLarge,
      titleLarge: AppTextStyles.xRegular,
      bodyLarge: AppTextStyles.regularBody,
      bodyMedium: AppTextStyles.sBody,
      bodySmall: AppTextStyles.xsBody,
      labelLarge: AppTextStyles.mediumHeader,
    ),
    extensions: [
      appColorExtensionLight
    ]
  );
  static ThemeData darkTheme = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: appColorExtensionDark.brandColor1,
      scaffoldBackgroundColor: appColorExtensionDark.mainBackgroundGrey,
      fontFamily: 'Poppins',
      textTheme: const TextTheme(
        displayLarge: AppTextStyles.xLarge,
        titleLarge: AppTextStyles.xRegular,
        bodyLarge: AppTextStyles.regularBody,
        bodyMedium: AppTextStyles.sBody,
        bodySmall: AppTextStyles.xsBody,
        labelLarge: AppTextStyles.mediumHeader,
      ),
      extensions: [
        appColorExtensionDark
      ]
  );
}
