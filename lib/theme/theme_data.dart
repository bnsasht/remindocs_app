import 'package:material_ui/material_ui.dart';
import 'package:remindocs_app/constants/app_colors.dart';

ThemeData getApplicationTheme() {
  return ThemeData(
    scaffoldBackgroundColor: AppColors.background,
    fontFamily: 'Inter Regular',

    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontFamily: 'Manrope ExtraBold',
        fontSize: 30,
        height: 1.2,
        color: AppColors.darkNavy,
      ),
      headlineMedium: TextStyle(
        fontFamily: 'Manrope ExtraBold',
        fontSize: 28,
        color: AppColors.darkNavy,
      ),
      headlineSmall: TextStyle(
        fontFamily: 'Manrope ExtraBold',
        fontSize: 22,
        color: AppColors.primaryBlue,
      ),
      titleLarge: TextStyle(
        fontFamily: 'Manrope Bold',
        fontSize: 18,
        color: AppColors.darkNavy,
      ),
      titleMedium: TextStyle(
        fontFamily: 'Manrope SemiBold',
        fontSize: 16,
        color: AppColors.darkNavy,
      ),
      titleSmall: TextStyle(
        fontFamily: 'Manrope SemiBold',
        fontSize: 16,
        color: AppColors.darkNavy,
      ),
      labelMedium: TextStyle(
        fontFamily: 'Inter SemiBold',
        fontSize: 13,
        color: AppColors.primaryBlue,
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        textStyle: const TextStyle(
          fontFamily: 'Poppins SemiBold',
          fontSize: 16,
        ),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        textStyle: const TextStyle(
          fontFamily: 'Poppins Medium',
          fontSize: 16,
        ),
        foregroundColor: AppColors.darkNavy,
        side: const BorderSide(color: AppColors.primaryBlue, width: 1.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    ),
  );
}