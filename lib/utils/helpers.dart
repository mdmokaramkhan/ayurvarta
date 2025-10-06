// lib/utils/helpers.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math';
import 'constants.dart';

class Helpers {
  // SnackBar helpers
  static void showSnackBar(
    BuildContext context,
    String message, {
    Color? backgroundColor,
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
  }) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: backgroundColor ?? AppColors.success,
        duration: duration,
        action: action,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(UIConstants.radiusM),
        ),
      ),
    );
  }

  static void showSuccessSnackBar(BuildContext context, String message) {
    showSnackBar(context, message, backgroundColor: AppColors.success);
  }

  static void showErrorSnackBar(BuildContext context, String message) {
    showSnackBar(context, message, backgroundColor: AppColors.error);
  }

  static void showWarningSnackBar(BuildContext context, String message) {
    showSnackBar(context, message, backgroundColor: AppColors.warning);
  }

  static void showInfoSnackBar(BuildContext context, String message) {
    showSnackBar(context, message, backgroundColor: AppColors.info);
  }

  // Dialog helpers
  static Future<bool?> showConfirmDialog(
    BuildContext context, {
    required String title,
    required String message,
    String confirmText = 'Confirm',
    String cancelText = 'Cancel',
    Color? confirmColor,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(UIConstants.radiusL),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(cancelText),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: confirmColor ?? AppColors.primary,
            ),
            child: Text(confirmText),
          ),
        ],
      ),
    );
  }

  static Future<void> showInfoDialog(
    BuildContext context, {
    required String title,
    required String message,
    String buttonText = 'OK',
  }) {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(UIConstants.radiusL),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(buttonText),
          ),
        ],
      ),
    );
  }

  // Loading dialog
  static void showLoadingDialog(
    BuildContext context, {
    String message = 'Loading...',
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Row(
          children: [
            const CircularProgressIndicator(),
            const SizedBox(width: UIConstants.spacingM),
            Expanded(child: Text(message)),
          ],
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(UIConstants.radiusL),
        ),
      ),
    );
  }

  static void hideLoadingDialog(BuildContext context) {
    Navigator.of(context).pop();
  }

  // BMI calculations
  static double calculateBMI(double weightKg, double heightCm) {
    final heightM = heightCm / 100;
    return weightKg / pow(heightM, 2);
  }

  static String getBMICategory(double bmi) {
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 25.0) return 'Normal weight';
    if (bmi < 30.0) return 'Overweight';
    return 'Obese';
  }

  static Color getBMIColor(double bmi) {
    if (bmi < 18.5) return AppColors.warning;
    if (bmi < 25.0) return AppColors.success;
    if (bmi < 30.0) return AppColors.warning;
    return AppColors.error;
  }

  // Number utilities
  static double roundDouble(double value, int places) {
    final mod = pow(10.0, places);
    return ((value * mod).round().toDouble() / mod);
  }

  static int calculateAge(DateTime birthDate) {
    final now = DateTime.now();
    int age = now.year - birthDate.year;
    if (now.month < birthDate.month ||
        (now.month == birthDate.month && now.day < birthDate.day)) {
      age--;
    }
    return age;
  }

  // Dosha calculations
  static Map<String, double> calculateDoshaBalance(Map<String, int> answers) {
    // Simplified dosha calculation based on questionnaire answers
    // In a real app, this would be more sophisticated
    int vataScore = 0;
    int pittaScore = 0;
    int kaphaScore = 0;

    // Example scoring logic (this would be based on actual Ayurvedic principles)
    answers.forEach((question, answer) {
      switch (answer) {
        case 1: // Vata characteristics
          vataScore += 3;
          break;
        case 2: // Pitta characteristics
          pittaScore += 3;
          break;
        case 3: // Kapha characteristics
          kaphaScore += 3;
          break;
      }
    });

    final total = vataScore + pittaScore + kaphaScore;
    if (total == 0) {
      return {'Vata': 0.33, 'Pitta': 0.33, 'Kapha': 0.34};
    }

    return {
      'Vata': vataScore / total,
      'Pitta': pittaScore / total,
      'Kapha': kaphaScore / total,
    };
  }

  static String getDominantDosha(Map<String, double> doshaBalance) {
    final entries = doshaBalance.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return entries.first.key;
  }

  static Color getDoshaColor(String dosha) {
    switch (dosha.toLowerCase()) {
      case 'vata':
        return AppColors.vata;
      case 'pitta':
        return AppColors.pitta;
      case 'kapha':
        return AppColors.kapha;
      default:
        return AppColors.primary;
    }
  }

  // Calorie calculations
  static double calculateBasalMetabolicRate(
    double weightKg,
    double heightCm,
    int age,
    String gender,
  ) {
    // Harris-Benedict equation
    if (gender.toLowerCase() == 'male') {
      return 88.362 + (13.397 * weightKg) + (4.799 * heightCm) - (5.677 * age);
    } else {
      return 447.593 + (9.247 * weightKg) + (3.098 * heightCm) - (4.330 * age);
    }
  }

  static double calculateDailyCalorieNeeds(double bmr, String activityLevel) {
    switch (activityLevel.toLowerCase()) {
      case 'sedentary':
        return bmr * 1.2;
      case 'light':
        return bmr * 1.375;
      case 'moderate':
        return bmr * 1.55;
      case 'active':
        return bmr * 1.725;
      case 'very active':
        return bmr * 1.9;
      default:
        return bmr * 1.2;
    }
  }

  // Utility functions
  static void hideKeyboard(BuildContext context) {
    FocusScope.of(context).unfocus();
  }

  static void copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
  }

  static bool isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9.!#$%&*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*$',
    );
    return emailRegex.hasMatch(email);
  }

  static String generateId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }

  static String generateShortId() {
    final random = Random();
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    return List.generate(
      8,
      (index) => chars[random.nextInt(chars.length)],
    ).join();
  }

  // Date utilities
  static bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  static bool isYesterday(DateTime date) {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return date.year == yesterday.year &&
        date.month == yesterday.month &&
        date.day == yesterday.day;
  }

  static bool isThisWeek(DateTime date) {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final endOfWeek = startOfWeek.add(const Duration(days: 6));

    return date.isAfter(startOfWeek.subtract(const Duration(seconds: 1))) &&
        date.isBefore(endOfWeek.add(const Duration(seconds: 1)));
  }

  // Color utilities
  static Color lightenColor(Color color, [double amount = 0.1]) {
    final hsl = HSLColor.fromColor(color);
    final lightness = (hsl.lightness + amount).clamp(0.0, 1.0);
    return hsl.withLightness(lightness).toColor();
  }

  static Color darkenColor(Color color, [double amount = 0.1]) {
    final hsl = HSLColor.fromColor(color);
    final lightness = (hsl.lightness - amount).clamp(0.0, 1.0);
    return hsl.withLightness(lightness).toColor();
  }

  // Navigation helpers
  static void navigateAndReplace(BuildContext context, Widget page) {
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => page));
  }

  static void navigateAndClearStack(BuildContext context, Widget page) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => page),
      (route) => false,
    );
  }

  // Device info
  static bool isTablet(BuildContext context) {
    final diagonal = MediaQuery.of(context).size.shortestSide;
    return diagonal > 600;
  }

  static bool isLandscape(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.landscape;
  }

  // Text utilities
  static String getInitials(String name) {
    final names = name.trim().split(' ');
    if (names.length == 1) {
      return names[0].substring(0, min(2, names[0].length)).toUpperCase();
    }
    return '${names[0][0]}${names[names.length - 1][0]}'.toUpperCase();
  }

  static String maskPhoneNumber(String phoneNumber) {
    if (phoneNumber.length < 4) return phoneNumber;
    final visibleEnd = phoneNumber.substring(phoneNumber.length - 4);
    final masked = '*' * (phoneNumber.length - 4);
    return '$masked$visibleEnd';
  }

  static String maskEmail(String email) {
    final parts = email.split('@');
    if (parts.length != 2) return email;

    final username = parts[0];
    final domain = parts[1];

    if (username.length <= 2) return email;

    final visibleStart = username.substring(0, 2);
    final visibleEnd = username.length > 3
        ? username.substring(username.length - 1)
        : '';
    final masked =
        '*' * (username.length - visibleStart.length - visibleEnd.length);

    return '$visibleStart$masked$visibleEnd@$domain';
  }

  // List utilities
  static List<T> removeDuplicates<T>(List<T> list) {
    return list.toSet().toList();
  }

  static List<T> chunk<T>(List<T> list, int size) {
    final chunks = <List<T>>[];
    for (int i = 0; i < list.length; i += size) {
      chunks.add(list.sublist(i, min(i + size, list.length)));
    }
    return chunks.expand((chunk) => chunk).toList();
  }

  // Vibration helper
  static void hapticFeedback() {
    HapticFeedback.lightImpact();
  }

  static void strongHapticFeedback() {
    HapticFeedback.heavyImpact();
  }

  // Debug helpers
  static void debugLog(String message, [String? tag]) {
    if (tag != null) {
      debugPrint('[$tag] $message');
    } else {
      debugPrint(message);
    }
  }

  // Food and nutrition helpers
  static double calculateProteinNeeds(double weightKg, String activityLevel) {
    // Protein needs in grams per kg of body weight
    switch (activityLevel.toLowerCase()) {
      case 'sedentary':
        return weightKg * 0.8;
      case 'light':
        return weightKg * 1.0;
      case 'moderate':
        return weightKg * 1.2;
      case 'active':
        return weightKg * 1.4;
      case 'very active':
        return weightKg * 1.6;
      default:
        return weightKg * 0.8;
    }
  }

  static Map<String, double> calculateMacroDistribution(
    double totalCalories, {
    double proteinPercentage = 0.2,
    double carbohydratePercentage = 0.5,
    double fatPercentage = 0.3,
  }) {
    return {
      'protein': (totalCalories * proteinPercentage) / 4, // 4 calories per gram
      'carbohydrates':
          (totalCalories * carbohydratePercentage) / 4, // 4 calories per gram
      'fat': (totalCalories * fatPercentage) / 9, // 9 calories per gram
    };
  }
}
