import 'package:flutter/material.dart';
import '../theme/app_decorations.dart';
import '../utils/ui_constants.dart';

/// Card personalizado con estilos consistentes
class CustomCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final double? elevation;
  final Color? color;
  final VoidCallback? onTap;
  final double borderRadius;

  const CustomCard({
    super.key,
    required this.child,
    this.padding,
    this.elevation,
    this.color,
    this.onTap,
    this.borderRadius = UIConstants.radiusLG,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      decoration: AppDecorations.cardDecoration(
        color: color,
        borderRadius: borderRadius,
        elevation: elevation ?? UIConstants.elevationSM,
      ),
      padding: padding ?? UIConstants.paddingMD,
      child: child,
    );

    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(borderRadius),
        child: card,
      );
    }

    return card;
  }
}

/// Card con sombra elevada
class ElevatedCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final VoidCallback? onTap;

  const ElevatedCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      elevation: UIConstants.elevationMD,
      padding: padding,
      onTap: onTap,
      child: child,
    );
  }
}

/// Card con gradiente
class GradientCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final VoidCallback? onTap;

  const GradientCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      decoration: AppDecorations.primaryGradient(),
      padding: padding ?? UIConstants.paddingMD,
      child: DefaultTextStyle(
        style: const TextStyle(color: Colors.white),
        child: child,
      ),
    );

    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(UIConstants.radiusLG),
        child: card,
      );
    }

    return card;
  }
}
