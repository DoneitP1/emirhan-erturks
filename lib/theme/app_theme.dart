import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.deepPurple,
          brightness: Brightness.light,
          surface: AppColors.offWhiteBg,
        ),
        scaffoldBackgroundColor: AppColors.offWhiteBg,
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: AppColors.lightPurple.withOpacity(0.6),
          indicatorColor: AppColors.lightPurple,
          labelTextStyle: WidgetStateProperty.all(
            const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontWeight: FontWeight.bold),
          titleLarge: TextStyle(fontWeight: FontWeight.w600),
          bodyMedium: TextStyle(fontWeight: FontWeight.normal),
        ),
      );
}
