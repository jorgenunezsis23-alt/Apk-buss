import 'package:flutter/material.dart';
import '../theme/app_decorations.dart';
import '../theme/text_styles.dart';
import '../utils/ui_constants.dart';

/// Botón personalizado reutilizable
/// Uso: CustomButton(text: 'Login', onPressed: () {})
class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final ButtonType type;
  final bool isFullWidth;
  final IconData? icon;
  final double? width;
  final double? height;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.type = ButtonType.primary,
    this.isFullWidth = false,
    this.icon,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final buttonStyle = _getButtonStyle();
    final textStyle = _getTextStyle();

    Widget buttonChild = isLoading
        ? const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          )
        : icon != null
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: UIConstants.iconSM),
                  UIConstants.horizontalSpaceXS,
                  Text(text, style: textStyle),
                ],
              )
            : Text(text, style: textStyle);

    final button = type == ButtonType.outlined
        ? OutlinedButton(
            onPressed: isLoading ? null : onPressed,
            style: buttonStyle,
            child: buttonChild,
          )
        : type == ButtonType.text
            ? TextButton(
                onPressed: isLoading ? null : onPressed,
                style: buttonStyle,
                child: buttonChild,
              )
            : ElevatedButton(
                onPressed: isLoading ? null : onPressed,
                style: buttonStyle,
                child: buttonChild,
              );

    if (isFullWidth) {
      return SizedBox(
        width: double.infinity,
        height: height ?? UIConstants.buttonHeightMedium,
        child: button,
      );
    }

    return SizedBox(
      width: width,
      height: height ?? UIConstants.buttonHeightMedium,
      child: button,
    );
  }

  ButtonStyle _getButtonStyle() {
    switch (type) {
      case ButtonType.primary:
        return AppDecorations.primaryButtonStyle;
      case ButtonType.secondary:
        return AppDecorations.secondaryButtonStyle;
      case ButtonType.outlined:
        return AppDecorations.outlinedButtonStyle;
      case ButtonType.text:
        return AppDecorations.textButtonStyle;
    }
  }

  TextStyle _getTextStyle() {
    if (type == ButtonType.text || type == ButtonType.outlined) {
      return AppTextStyles.buttonMedium.copyWith(
        color: type == ButtonType.text ? null : Colors.black87,
      );
    }
    return AppTextStyles.buttonMedium;
  }
}

enum ButtonType { primary, secondary, outlined, text }
