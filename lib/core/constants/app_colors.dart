import 'package:flutter/material.dart';

class AppColors {
  // === PRIMARY PALETTE ===
  static const Color primary        = Color(0xFFFF6B81);  // Soft vibrant pink
  static const Color primaryLight   = Color(0xFFFF9EAA);  // Pastel pink
  static const Color primaryDark    = Color(0xFFE05263);  // Deep Pastel Pink

  // === SECONDARY PALETTE ===
  static const Color secondary      = Color(0xFFA29BFE);  // Soft lilac/purple
  static const Color secondaryLight = Color(0xFFD6A2E8);  // Light lilac
  static const Color secondaryDark  = Color(0xFF4A1FB5);  // Deep Purple

  // === ACCENT ===
  static const Color accent         = Color(0xFF00D4FF);  // Cyan Glow
  static const Color accentWarm     = Color(0xFFFF7A50);  // Coral

  // === BACKGROUND ===
  static const Color bgLight        = Color(0xFFFFF7F9);  // Very light warm pink tint
  static const Color bgDark         = Color(0xFF0D0B1E);  // Near Black Purple
  static const Color bgCard         = Color(0xFF1A1535);  // Dark Card
  static const Color bgCardLight    = Color(0xFF231D4A);  // Lighter Card
  static const Color bgSurface      = Color(0xFF2D2560);  // Surface

  // === TEXT ===
  static const Color textDark       = Color(0xFF2D2560);  // Dark Purple for light backgrounds
  static const Color textPrimary    = Color(0xFFFFFFFF);  // White
  static const Color textSecondary  = Color(0xFFB8B0D8);  // Soft Lavender
  static const Color textHint       = Color(0xFF7A7299);  // Muted Purple

  // === STATUS ===
  static const Color success        = Color(0xFF00E676);  // Green
  static const Color warning        = Color(0xFFFFD740);  // Amber
  static const Color error          = Color(0xFFFF5252);  // Red
  static const Color info           = Color(0xFF40C4FF);  // Blue

  // === MOOD COLORS ===
  static const Color moodHappy      = Color(0xFFFFD740);  // Kuning
  static const Color moodNeutral    = Color(0xFF90CAF9);  // Biru muda
  static const Color moodSad        = Color(0xFF7986CB);  // Ungu
  static const Color moodTired      = Color(0xFFA5D6A7);  // Hijau muda
  static const Color moodAngry      = Color(0xFFEF5350);  // Merah

  // === GRADIENTS ===
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFE91E8C), Color(0xFF6C3DE0)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient bgGradient = LinearGradient(
    colors: [Color(0xFF0D0B1E), Color(0xFF1A1045)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient streakGradient = LinearGradient(
    colors: [Color(0xFFFF6B35), Color(0xFFE91E8C)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF231D4A), Color(0xFF1A1535)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
