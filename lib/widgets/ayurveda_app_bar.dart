// lib/widgets/ayurveda_app_bar.dart

import 'package:flutter/material.dart';
import '../theme/component_themes.dart';
import '../theme/text_theme.dart';

class AyurvedaAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final Widget? leading;
  final bool centerTitle;
  final double elevation;

  const AyurvedaAppBar({
    super.key,
    required this.title,
    this.actions,
    this.leading,
    this.centerTitle = true,
    this.elevation = 2,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title, style: AppTextTheme.appBarTitle),
      actions: actions,
      leading: leading,
      centerTitle: centerTitle,
      elevation: elevation,
      // Gradient background
      flexibleSpace: Container(decoration: AppComponentThemes.appBarGradient),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

// Usage example widget for gradient buttons
class AyurvedaButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonType type;
  final bool isFullWidth;

  const AyurvedaButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.type = ButtonType.primary,
    this.isFullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    Widget button = switch (type) {
      ButtonType.primary => _buildPrimaryButton(),
      ButtonType.gradient => _buildGradientButton(),
      ButtonType.golden => _buildGoldenButton(),
    };

    return isFullWidth
        ? SizedBox(width: double.infinity, child: button)
        : button;
  }

  Widget _buildPrimaryButton() {
    return ElevatedButton(onPressed: onPressed, child: Text(text));
  }

  Widget _buildGradientButton() {
    return Container(
      decoration: AppComponentThemes.primaryGradientDecoration,
      child: ElevatedButton(
        onPressed: onPressed,
        style: AppComponentThemes.primaryGradientButtonStyle,
        child: Text(text, style: AppTextTheme.buttonText),
      ),
    );
  }

  Widget _buildGoldenButton() {
    return ElevatedButton(
      onPressed: onPressed,
      style: AppComponentThemes.goldenAccentButtonStyle,
      child: Text(text),
    );
  }
}

enum ButtonType { primary, gradient, golden }
