import 'package:flutter/material.dart';

/// Design System basé sur la référence visuelle fournie
/// Palette de couleurs moderne avec gradients colorés
class AppColors {
  // Couleurs primaires du gradient
  static const Color purple = Color(0xFF8B5CF6);
  static const Color blue = Color(0xFF1D4ED8);
  static const Color pink = Color(0xFFEC4899);
  static const Color orange = Color(0xFFF97316);
  
  // Couleurs secondaires
  static const Color primaryLight = Color(0xFF60A5FA);
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  
  // Backgrounds
  static const Color background = Color(0xFFF8FAFC);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color cardSecondary = Color(0xFFF1F5F9);
  
  // Text colors
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textTertiary = Color(0xFF94A3B8);
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [purple, blue],
  );
  
  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [pink, orange],
  );
  
  static const LinearGradient successGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF34D399), success],
  );
  
  // Glassmorphism overlay
  static Color glassOverlay = Colors.white.withValues(alpha: 0.1);
}
