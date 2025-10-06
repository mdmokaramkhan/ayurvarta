// lib/screens/theme_demo_screen.dart

import 'package:flutter/material.dart';
import '../widgets/ayurveda_app_bar.dart';
import '../theme/text_theme.dart';
import '../utils/constants.dart';

class ThemeDemoScreen extends StatelessWidget {
  const ThemeDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AyurvedaAppBar(title: 'Ayurveda Theme Demo'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Typography Demo
            _buildTypographySection(),
            const SizedBox(height: 24),

            // Buttons Demo
            _buildButtonsSection(context),
            const SizedBox(height: 24),

            // Cards Demo
            _buildCardsSection(),
            const SizedBox(height: 24),

            // Colors Demo
            _buildColorsSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildTypographySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Typography', style: AppTextTheme.textTheme.headlineMedium),
        const SizedBox(height: 16),
        Text(
          'Headline Large - Bold Dark Green',
          style: AppTextTheme.textTheme.headlineLarge,
        ),
        const SizedBox(height: 8),
        Text(
          'Title Large - Earthy Brown Subheading',
          style: AppTextTheme.textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        Text(
          'Body Large - This is body text with high readability in neutral black color. Perfect for main content.',
          style: AppTextTheme.textTheme.bodyLarge,
        ),
        const SizedBox(height: 8),
        Text(
          'Label Small - Muted beige/gray caption text',
          style: AppTextTheme.textTheme.labelSmall,
        ),
      ],
    );
  }

  Widget _buildButtonsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Buttons', style: AppTextTheme.textTheme.headlineMedium),
        const SizedBox(height: 16),

        // Primary Button
        AyurvedaButton(
          text: 'Primary Button',
          onPressed: () => _showSnackBar(context, 'Primary button pressed!'),
          type: ButtonType.primary,
          isFullWidth: true,
        ),
        const SizedBox(height: 12),

        // Gradient Button
        AyurvedaButton(
          text: 'Gradient Button',
          onPressed: () => _showSnackBar(context, 'Gradient button pressed!'),
          type: ButtonType.gradient,
          isFullWidth: true,
        ),
        const SizedBox(height: 12),

        // Golden Accent Button
        AyurvedaButton(
          text: 'Golden Accent Button',
          onPressed: () => _showSnackBar(context, 'Golden button pressed!'),
          type: ButtonType.golden,
          isFullWidth: true,
        ),
      ],
    );
  }

  Widget _buildCardsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Cards', style: AppTextTheme.textTheme.headlineMedium),
        const SizedBox(height: 16),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Ayurvedic Assessment', style: AppTextTheme.cardTitle),
                const SizedBox(height: 8),
                Text(
                  'Discover your dosha constitution with our comprehensive assessment.',
                  style: AppTextTheme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(Icons.eco, color: AppColors.primary, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      'Personalized Results',
                      style: AppTextTheme.textTheme.labelSmall,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildColorsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Color Palette', style: AppTextTheme.textTheme.headlineMedium),
        const SizedBox(height: 16),

        // Primary Colors
        _buildColorRow('Primary', [
          AppColors.primaryDark,
          AppColors.primary,
          AppColors.primaryLight,
        ]),
        const SizedBox(height: 12),

        // Secondary Colors
        _buildColorRow('Secondary', [
          AppColors.secondaryDark,
          AppColors.secondary,
          AppColors.secondaryLight,
        ]),
        const SizedBox(height: 12),

        // Accent Colors
        _buildColorRow('Accent', [
          AppColors.accentDark,
          AppColors.accent,
          AppColors.accentLight,
        ]),
        const SizedBox(height: 12),

        // Dosha Colors
        _buildColorRow('Doshas', [
          AppColors.vata,
          AppColors.pitta,
          AppColors.kapha,
        ]),
      ],
    );
  }

  Widget _buildColorRow(String label, List<Color> colors) {
    return Row(
      children: [
        SizedBox(
          width: 80,
          child: Text(label, style: AppTextTheme.textTheme.labelMedium),
        ),
        Expanded(
          child: Row(
            children: colors
                .map(
                  (color) => Expanded(
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      margin: const EdgeInsets.only(right: 8),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }
}
