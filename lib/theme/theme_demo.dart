// lib/theme/theme_demo.dart

import 'package:flutter/material.dart';
import '../utils/constants.dart';
import 'index.dart';

/// Demo widget showcasing the theme system capabilities
class ThemeDemo extends StatelessWidget {
  const ThemeDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Theme System Demo')),
      body: SingleChildScrollView(
        padding: Theme.of(context).spacing.screenPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildColorSchemeDemo(context),
            SizedBox(height: Theme.of(context).spacing.sectionSpacing),
            _buildDoshaColorsDemo(context),
            SizedBox(height: Theme.of(context).spacing.sectionSpacing),
            _buildTypographyDemo(context),
            SizedBox(height: Theme.of(context).spacing.sectionSpacing),
            _buildComponentsDemo(context),
          ],
        ),
      ),
    );
  }

  Widget _buildColorSchemeDemo(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: Theme.of(context).spacing.cardPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Color Scheme', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: UIConstants.spacingM),
            Wrap(
              spacing: UIConstants.spacingS,
              runSpacing: UIConstants.spacingS,
              children: [
                _colorChip('Primary', colorScheme.primary),
                _colorChip('Secondary', colorScheme.secondary),
                _colorChip('Tertiary', colorScheme.tertiary),
                _colorChip('Error', colorScheme.error),
                _colorChip('Surface', colorScheme.surface),
                _colorChip('Background', colorScheme.background),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDoshaColorsDemo(BuildContext context) {
    final ayurvedaTheme = Theme.of(context).ayurveda;

    return Card(
      child: Padding(
        padding: Theme.of(context).spacing.cardPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Dosha Colors', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: UIConstants.spacingM),
            Row(
              children: [
                Expanded(
                  child: _doshaCard(
                    'Vata',
                    ayurvedaTheme.vataColor,
                    'Air & Space\nMovement & Creativity',
                  ),
                ),
                const SizedBox(width: UIConstants.spacingM),
                Expanded(
                  child: _doshaCard(
                    'Pitta',
                    ayurvedaTheme.pittaColor,
                    'Fire & Water\nTransformation & Energy',
                  ),
                ),
                const SizedBox(width: UIConstants.spacingM),
                Expanded(
                  child: _doshaCard(
                    'Kapha',
                    ayurvedaTheme.kaphaColor,
                    'Earth & Water\nStructure & Stability',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypographyDemo(BuildContext context) {
    return Card(
      child: Padding(
        padding: Theme.of(context).spacing.cardPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Typography', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: UIConstants.spacingM),
            Text(
              'Display Large',
              style: Theme.of(context).textTheme.displayLarge,
            ),
            Text(
              'Headline Large',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            Text('Title Large', style: Theme.of(context).textTheme.titleLarge),
            Text(
              'Body Large - This is the main body text used throughout the app.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            Text(
              'Body Medium - This is secondary text with lighter weight.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            Text(
              'Body Small - This is used for captions and helper text.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildComponentsDemo(BuildContext context) {
    return Card(
      child: Padding(
        padding: Theme.of(context).spacing.cardPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Components', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: UIConstants.spacingM),

            // Buttons
            Row(
              children: [
                ElevatedButton(onPressed: () {}, child: const Text('Elevated')),
                const SizedBox(width: UIConstants.spacingM),
                OutlinedButton(onPressed: () {}, child: const Text('Outlined')),
                const SizedBox(width: UIConstants.spacingM),
                TextButton(onPressed: () {}, child: const Text('Text')),
              ],
            ),

            const SizedBox(height: UIConstants.spacingM),

            // Input field
            const TextField(
              decoration: InputDecoration(
                labelText: 'Label',
                hintText: 'Hint text',
                helperText: 'Helper text',
              ),
            ),

            const SizedBox(height: UIConstants.spacingM),

            // Chips
            Wrap(
              spacing: UIConstants.spacingS,
              children: [
                Chip(
                  label: const Text('Vata'),
                  backgroundColor: Theme.of(
                    context,
                  ).ayurveda.vataColor.withOpacity(0.2),
                ),
                Chip(
                  label: const Text('Pitta'),
                  backgroundColor: Theme.of(
                    context,
                  ).ayurveda.pittaColor.withOpacity(0.2),
                ),
                Chip(
                  label: const Text('Kapha'),
                  backgroundColor: Theme.of(
                    context,
                  ).ayurveda.kaphaColor.withOpacity(0.2),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _colorChip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: UIConstants.spacingM,
        vertical: UIConstants.spacingS,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(UIConstants.radiusS),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: _getContrastColor(color),
          fontSize: UIConstants.fontSizeXS,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _doshaCard(String title, Color color, String description) {
    return Container(
      padding: const EdgeInsets.all(UIConstants.spacingM),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(UIConstants.radiusM),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            child: Icon(
              _getDoshaIcon(title),
              color: Colors.white,
              size: UIConstants.iconSizeM,
            ),
          ),
          const SizedBox(height: UIConstants.spacingS),
          Text(
            title,
            style: TextStyle(
              fontSize: UIConstants.fontSizeM,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
          const SizedBox(height: UIConstants.spacingXS),
          Text(
            description,
            style: TextStyle(
              fontSize: UIConstants.fontSizeXS,
              color: color.withOpacity(0.8),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Color _getContrastColor(Color color) {
    // Simple contrast calculation
    final brightness =
        (color.red * 299 + color.green * 587 + color.blue * 114) / 1000;
    return brightness > 128 ? Colors.black : Colors.white;
  }

  IconData _getDoshaIcon(String dosha) {
    switch (dosha.toLowerCase()) {
      case 'vata':
        return Icons.air;
      case 'pitta':
        return Icons.local_fire_department;
      case 'kapha':
        return Icons.water_drop;
      default:
        return Icons.spa;
    }
  }
}
