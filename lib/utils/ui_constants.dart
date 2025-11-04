import 'package:flutter/material.dart';

/// Constantes de UI para mantener consistencia en espaciados, tamaños, etc.
/// Similar a variables CSS (--spacing-sm, --spacing-md, etc.)
class UIConstants {
  // ============ SPACING (Espaciados) ============
  static const double spacingXXS = 4.0;
  static const double spacingXS = 8.0;
  static const double spacingSM = 12.0;
  static const double spacingMD = 16.0;
  static const double spacingLG = 20.0;
  static const double spacingXL = 24.0;
  static const double spacingXXL = 32.0;
  static const double spacing3XL = 40.0;
  static const double spacing4XL = 48.0;
  static const double spacing5XL = 64.0;

  // ============ PADDING (EdgeInsets) ============
  static const EdgeInsets paddingZero = EdgeInsets.zero;
  static const EdgeInsets paddingXS = EdgeInsets.all(spacingXS);
  static const EdgeInsets paddingSM = EdgeInsets.all(spacingSM);
  static const EdgeInsets paddingMD = EdgeInsets.all(spacingMD);
  static const EdgeInsets paddingLG = EdgeInsets.all(spacingLG);
  static const EdgeInsets paddingXL = EdgeInsets.all(spacingXL);
  static const EdgeInsets paddingXXL = EdgeInsets.all(spacingXXL);

  // Padding horizontal
  static const EdgeInsets paddingHorizontalXS =
      EdgeInsets.symmetric(horizontal: spacingXS);
  static const EdgeInsets paddingHorizontalSM =
      EdgeInsets.symmetric(horizontal: spacingSM);
  static const EdgeInsets paddingHorizontalMD =
      EdgeInsets.symmetric(horizontal: spacingMD);
  static const EdgeInsets paddingHorizontalLG =
      EdgeInsets.symmetric(horizontal: spacingLG);
  static const EdgeInsets paddingHorizontalXL =
      EdgeInsets.symmetric(horizontal: spacingXL);

  // Padding vertical
  static const EdgeInsets paddingVerticalXS =
      EdgeInsets.symmetric(vertical: spacingXS);
  static const EdgeInsets paddingVerticalSM =
      EdgeInsets.symmetric(vertical: spacingSM);
  static const EdgeInsets paddingVerticalMD =
      EdgeInsets.symmetric(vertical: spacingMD);
  static const EdgeInsets paddingVerticalLG =
      EdgeInsets.symmetric(vertical: spacingLG);
  static const EdgeInsets paddingVerticalXL =
      EdgeInsets.symmetric(vertical: spacingXL);

  // Padding para pantallas completas
  static const EdgeInsets screenPadding = EdgeInsets.all(spacingLG);
  static const EdgeInsets screenPaddingHorizontal =
      EdgeInsets.symmetric(horizontal: spacingLG);

  // ============ BORDER RADIUS ============
  static const double radiusXS = 4.0;
  static const double radiusSM = 8.0;
  static const double radiusMD = 12.0;
  static const double radiusLG = 16.0;
  static const double radiusXL = 20.0;
  static const double radiusXXL = 24.0;
  static const double radiusCircle = 999.0;

  // ============ ICON SIZES ============
  static const double iconXS = 16.0;
  static const double iconSM = 20.0;
  static const double iconMD = 24.0;
  static const double iconLG = 32.0;
  static const double iconXL = 48.0;
  static const double iconXXL = 64.0;
  static const double icon3XL = 80.0;

  // ============ ELEVATION (Sombras) ============
  static const double elevationNone = 0.0;
  static const double elevationXS = 1.0;
  static const double elevationSM = 2.0;
  static const double elevationMD = 4.0;
  static const double elevationLG = 8.0;
  static const double elevationXL = 12.0;

  // ============ FONT SIZES ============
  static const double fontSizeXXS = 10.0;
  static const double fontSizeXS = 12.0;
  static const double fontSizeSM = 14.0;
  static const double fontSizeMD = 16.0;
  static const double fontSizeLG = 18.0;
  static const double fontSizeXL = 20.0;
  static const double fontSizeXXL = 24.0;
  static const double fontSize3XL = 32.0;
  static const double fontSize4XL = 40.0;
  static const double fontSize5XL = 48.0;

  // ============ LINE HEIGHT ============
  static const double lineHeightTight = 1.2;
  static const double lineHeightNormal = 1.5;
  static const double lineHeightRelaxed = 1.8;

  // ============ BUTTON SIZES ============
  static const double buttonHeightSmall = 36.0;
  static const double buttonHeightMedium = 48.0;
  static const double buttonHeightLarge = 56.0;

  static const EdgeInsets buttonPaddingSmall =
      EdgeInsets.symmetric(horizontal: 16, vertical: 8);
  static const EdgeInsets buttonPaddingMedium =
      EdgeInsets.symmetric(horizontal: 24, vertical: 12);
  static const EdgeInsets buttonPaddingLarge =
      EdgeInsets.symmetric(horizontal: 32, vertical: 16);

  // ============ AVATAR SIZES ============
  static const double avatarSizeSmall = 32.0;
  static const double avatarSizeMedium = 48.0;
  static const double avatarSizeLarge = 64.0;
  static const double avatarSizeXLarge = 96.0;

  // ============ CARD SIZES ============
  static const double cardMinHeight = 100.0;
  static const double cardMaxWidth = 600.0;

  // ============ DIVIDER ============
  static const double dividerThickness = 1.0;
  static const double dividerIndent = 16.0;

  // ============ SIZED BOXES (Espacios verticales/horizontales) ============
  static const SizedBox verticalSpaceXXS = SizedBox(height: spacingXXS);
  static const SizedBox verticalSpaceXS = SizedBox(height: spacingXS);
  static const SizedBox verticalSpaceSM = SizedBox(height: spacingSM);
  static const SizedBox verticalSpaceMD = SizedBox(height: spacingMD);
  static const SizedBox verticalSpaceLG = SizedBox(height: spacingLG);
  static const SizedBox verticalSpaceXL = SizedBox(height: spacingXL);
  static const SizedBox verticalSpaceXXL = SizedBox(height: spacingXXL);
  static const SizedBox verticalSpace3XL = SizedBox(height: spacing3XL);
  static const SizedBox verticalSpace4XL = SizedBox(height: spacing4XL);

  static const SizedBox horizontalSpaceXXS = SizedBox(width: spacingXXS);
  static const SizedBox horizontalSpaceXS = SizedBox(width: spacingXS);
  static const SizedBox horizontalSpaceSM = SizedBox(width: spacingSM);
  static const SizedBox horizontalSpaceMD = SizedBox(width: spacingMD);
  static const SizedBox horizontalSpaceLG = SizedBox(width: spacingLG);
  static const SizedBox horizontalSpaceXL = SizedBox(width: spacingXL);
  static const SizedBox horizontalSpaceXXL = SizedBox(width: spacingXXL);

  // ============ DURATIONS (Animaciones) ============
  static const Duration durationFast = Duration(milliseconds: 150);
  static const Duration durationNormal = Duration(milliseconds: 300);
  static const Duration durationSlow = Duration(milliseconds: 500);
  static const Duration durationVerySlow = Duration(milliseconds: 1000);

  // ============ OPACITY ============
  static const double opacityDisabled = 0.5;
  static const double opacityLight = 0.7;
  static const double opacityMedium = 0.85;
  static const double opacityFull = 1.0;

  // ============ CONSTRAINTS ============
  static const double maxContentWidth = 1200.0;
  static const double minTapTargetSize = 48.0;

  // ============ ASPECT RATIOS ============
  static const double aspectRatioSquare = 1.0;
  static const double aspectRatioWide = 16 / 9;
  static const double aspectRatioPortrait = 3 / 4;
}
