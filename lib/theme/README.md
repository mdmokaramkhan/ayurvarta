# Ayurvarta Theme System

This folder contains a comprehensive theme management system for the Ayurvarta app, organized into modular files for better maintainability.

## File Structure

### `app_theme.dart`
- **Main theme file** that combines all theme components
- Exports `AppTheme.lightTheme` and `AppTheme.darkTheme`
- Includes Material 3 support with custom extensions
- Handles theme switching and system theme response

### `color_scheme.dart`
- **Color definitions** following Material 3 ColorScheme
- Light and dark theme color schemes
- **Dosha-specific color schemes** for Vata, Pitta, and Kapha
- Semantic color naming (primary, secondary, error, surface, etc.)

### `text_theme.dart`
- **Typography system** with Material 3 text styles
- Custom text styles for specific use cases:
  - App bar titles
  - Button text
  - Card content
  - Input fields
  - Error/success messages
  - Nutrition labels
  - Dosha text

### `component_themes.dart`
- **Component-specific theming** for all UI elements:
  - AppBar, Cards, Buttons
  - Input fields, Icons, Dividers
  - Bottom navigation, Chips, Dialogs
  - SnackBars, TabBars, Form controls
  - Progress indicators, Lists
- Both light and dark theme variants

### `theme_extensions.dart`
- **Custom theme extensions** for Ayurveda-specific properties:
  - `AyurvedaThemeExtension`: Dosha colors, nutrition colors, meal time colors
  - `SpacingThemeExtension`: Custom spacing and dimensions
- Supports theme interpolation for smooth transitions

### `index.dart`
- **Barrel export** file for clean imports
- Single import point for all theme components

## Usage

### Basic Usage
```dart
import 'theme/index.dart';

// In your MaterialApp
MaterialApp(
  theme: AppTheme.lightTheme,
  darkTheme: AppTheme.darkTheme,
  themeMode: ThemeMode.system,
  // ...
)
```

### Using Custom Extensions
```dart
// Access Ayurveda-specific colors
final vataColor = Theme.of(context).ayurveda.vataColor;
final pittaColor = Theme.of(context).ayurveda.pittaColor;
final kaphaColor = Theme.of(context).ayurveda.kaphaColor;

// Access custom spacing
final cardPadding = Theme.of(context).spacing.cardPadding;
final screenPadding = Theme.of(context).spacing.screenPadding;
```

### Dosha-Specific Theming
```dart
// Apply dosha-specific color scheme
ColorScheme doshaScheme = AppColorScheme.doshaColorSchemes['vata']!;

// Or use the extension
Color doshaColor = Theme.of(context).ayurveda.doshaCardColors['vata']!;
```

## Features

### ✅ Material 3 Support
- Uses Material 3 design system
- Modern color schemes and typography
- Semantic color naming
- Dynamic color support ready

### ✅ Ayurveda-Specific Design
- Dosha-based color palettes
- Nature-inspired colors
- Health and nutrition focused UI
- Traditional meets modern design

### ✅ Comprehensive Coverage
- All Flutter components themed
- Light and dark theme support
- Custom components for specific needs
- Consistent spacing and typography

### ✅ Developer Experience
- Modular organization
- Type-safe theme access
- Easy customization
- Clean import structure

### ✅ Accessibility
- High contrast colors
- Readable typography
- Proper semantic colors
- WCAG compliance ready

## Customization

To customize the theme:

1. **Colors**: Modify `AppColors` in `constants.dart` or color schemes in `color_scheme.dart`
2. **Typography**: Adjust text styles in `text_theme.dart`
3. **Components**: Update specific component themes in `component_themes.dart`
4. **Extensions**: Add custom properties in `theme_extensions.dart`

## Best Practices

1. **Use semantic colors** from the color scheme instead of hardcoded colors
2. **Access theme through context** using `Theme.of(context)`
3. **Use custom extensions** for app-specific theming needs
4. **Test both light and dark themes** for proper contrast and readability
5. **Keep theme logic separate** from business logic

This theme system provides a solid foundation for consistent, maintainable, and beautiful UI across the entire Ayurvarta application.