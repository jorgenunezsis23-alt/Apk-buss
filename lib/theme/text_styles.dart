import 'package:flutter/material.dart';
import 'app_theme.dart';

/// Estilos de texto centralizados para toda la aplicación
/// Similar a CSS, estos estilos pueden ser reutilizados en cualquier parte
class AppTextStyles {
  // ============ HEADINGS ============
  static const TextStyle heading1 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppTheme.primaryColor,
    height: 1.2,
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppTheme.primaryColor,
    height: 1.3,
  );

  static const TextStyle heading3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppTheme.primaryColor,
    height: 1.4,
  );

  static const TextStyle heading4 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );

  // ============ BODY TEXT ============
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    height: 1.5,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    height: 1.5,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    height: 1.4,
  );

  // ============ BUTTON TEXT ============
  static const TextStyle buttonLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  static const TextStyle buttonMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  // ============ SUBTITLE / CAPTION ============
  static TextStyle subtitle = TextStyle(
    fontSize: 14,
    color: Colors.grey[600],
    height: 1.4,
  );

  static TextStyle caption = TextStyle(
    fontSize: 12,
    color: Colors.grey[600],
    height: 1.3,
  );

  // ============ SPECIALIZED STYLES ============
  static const TextStyle price = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppTheme.primaryColor,
  );

  static const TextStyle priceSmall = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppTheme.primaryColor,
  );

  static const TextStyle label = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: Colors.black87,
  );

  static TextStyle hint = TextStyle(
    fontSize: 14,
    color: Colors.grey[600],
    fontStyle: FontStyle.italic,
  );

  static const TextStyle error = TextStyle(
    fontSize: 12,
    color: AppTheme.errorColor,
  );

  static const TextStyle success = TextStyle(
    fontSize: 14,
    color: AppTheme.secondaryColor,
    fontWeight: FontWeight.w500,
  );

  // ============ SPECIAL COMPONENTS ============
  static const TextStyle appBarTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  static const TextStyle tabLabel = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle chipText = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
  );

  // ============ HELPER METHODS ============
  static TextStyle withColor(TextStyle style, Color color) {
    return style.copyWith(color: color);
  }

  static TextStyle withWeight(TextStyle style, FontWeight weight) {
    return style.copyWith(fontWeight: weight);
  }

  static TextStyle withSize(TextStyle style, double size) {
    return style.copyWith(fontSize: size);
  }
}
