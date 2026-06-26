import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTypography {
  static TextTheme get textTheme {
    return const TextTheme(
      displayLarge: TextStyle(fontFamily: 'ChineseRocks', fontSize: 57, color: AppColors.ghostWhite),
      displayMedium: TextStyle(fontFamily: 'ChineseRocks', fontSize: 45, color: AppColors.ghostWhite),
      displaySmall: TextStyle(fontFamily: 'ChineseRocks', fontSize: 36, color: AppColors.ghostWhite),
      
      headlineLarge: TextStyle(fontFamily: 'ChineseRocks', fontSize: 32, color: AppColors.ghostWhite),
      headlineMedium: TextStyle(fontFamily: 'ChineseRocks', fontSize: 28, color: AppColors.ghostWhite),
      headlineSmall: TextStyle(fontFamily: 'ChineseRocks', fontSize: 24, color: AppColors.ghostWhite),
      
      titleLarge: TextStyle(fontFamily: 'ChineseRocks', fontSize: 22, color: AppColors.ghostWhite),
      titleMedium: TextStyle(fontFamily: 'ChineseRocks', fontSize: 16, color: AppColors.ghostWhite),
      titleSmall: TextStyle(fontFamily: 'ChineseRocks', fontSize: 14, color: AppColors.ghostWhite),
      
      bodyLarge: TextStyle(fontFamily: 'ChineseRocks', fontSize: 18, color: AppColors.ghostWhite),
      bodyMedium: TextStyle(fontFamily: 'ChineseRocks', fontSize: 16, color: AppColors.ghostWhite),
      bodySmall: TextStyle(fontFamily: 'ChineseRocks', fontSize: 14, color: AppColors.ghostWhite),
      
      labelLarge: TextStyle(fontFamily: 'ChineseRocks', fontSize: 16, color: AppColors.ghostWhite),
      labelMedium: TextStyle(fontFamily: 'ChineseRocks', fontSize: 14, color: AppColors.ghostWhite),
      labelSmall: TextStyle(fontFamily: 'ChineseRocks', fontSize: 11, color: AppColors.ghostWhite),
    );
  }
}
