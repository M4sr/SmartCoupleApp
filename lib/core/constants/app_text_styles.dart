import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  // Display (Playfair — untuk judul besar & headline emosional)
  static const TextStyle displayLarge = TextStyle(
    fontFamily: 'Playfair Display',
    fontSize: 32, fontWeight: FontWeight.w700,
    color: AppColors.textPrimary, letterSpacing: -0.5,
  );
  static const TextStyle displayMedium = TextStyle(
    fontFamily: 'Playfair Display',
    fontSize: 24, fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  // Headings (Poppins Bold)
  static const TextStyle h1 = TextStyle(
    fontFamily: 'Poppins', fontSize: 22,
    fontWeight: FontWeight.w700, color: AppColors.textPrimary,
  );
  static const TextStyle h2 = TextStyle(
    fontFamily: 'Poppins', fontSize: 18,
    fontWeight: FontWeight.w600, color: AppColors.textPrimary,
  );
  static const TextStyle h3 = TextStyle(
    fontFamily: 'Poppins', fontSize: 16,
    fontWeight: FontWeight.w600, color: AppColors.textPrimary,
  );

  // Body
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: 'Poppins', fontSize: 15,
    fontWeight: FontWeight.w400, color: AppColors.textPrimary,
  );
  static const TextStyle bodyMedium = TextStyle(
    fontFamily: 'Poppins', fontSize: 13,
    fontWeight: FontWeight.w400, color: AppColors.textSecondary,
  );
  static const TextStyle bodySmall = TextStyle(
    fontFamily: 'Poppins', fontSize: 11,
    fontWeight: FontWeight.w400, color: AppColors.textHint,
  );

  // Labels & Captions
  static const TextStyle label = TextStyle(
    fontFamily: 'Poppins', fontSize: 12,
    fontWeight: FontWeight.w600, color: AppColors.textPrimary,
    letterSpacing: 0.5,
  );
  static const TextStyle caption = TextStyle(
    fontFamily: 'Poppins', fontSize: 10,
    fontWeight: FontWeight.w400, color: AppColors.textHint,
    letterSpacing: 0.3,
  );

  // Button Text
  static const TextStyle buttonPrimary = TextStyle(
    fontFamily: 'Poppins', fontSize: 15,
    fontWeight: FontWeight.w600, color: AppColors.textPrimary,
    letterSpacing: 0.3,
  );
  static const TextStyle buttonSecondary = TextStyle(
    fontFamily: 'Poppins', fontSize: 14,
    fontWeight: FontWeight.w500, color: AppColors.primary,
    letterSpacing: 0.3,
  );

  // Number / Counter (streak, hari, dll)
  static const TextStyle counter = TextStyle(
    fontFamily: 'Poppins', fontSize: 56,
    fontWeight: FontWeight.w700, color: AppColors.textPrimary,
    letterSpacing: -2,
  );
}
