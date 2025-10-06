// lib/utils/formatters.dart

class Formatters {
  // Date formatting
  static String formatDate(DateTime date) {
    return "${date.day.toString().padLeft(2, '0')}-${date.month.toString().padLeft(2, '0')}-${date.year}";
  }

  static String formatDateLong(DateTime date) {
    final months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    final weekdays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    return "${weekdays[date.weekday - 1]}, ${months[date.month - 1]} ${date.day}, ${date.year}";
  }

  static String formatDateShort(DateTime date) {
    return "${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year.toString().substring(2)}";
  }

  static String formatDateForApi(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }

  static String formatDateTimeForApi(DateTime dateTime) {
    return "${formatDateForApi(dateTime)}T${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}:${dateTime.second.toString().padLeft(2, '0')}";
  }

  // Time formatting
  static String formatTime(DateTime date) {
    return "${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}";
  }

  static String formatTime12Hour(DateTime date) {
    final hour = date.hour == 0
        ? 12
        : (date.hour > 12 ? date.hour - 12 : date.hour);
    final period = date.hour < 12 ? 'AM' : 'PM';
    return "${hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')} $period";
  }

  static String formatTimeWithSeconds(DateTime date) {
    return "${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}:${date.second.toString().padLeft(2, '0')}";
  }

  // DateTime formatting
  static String formatDateTime(DateTime dateTime) {
    return "${formatDate(dateTime)} ${formatTime(dateTime)}";
  }

  static String formatDateTimeLong(DateTime dateTime) {
    return "${formatDateLong(dateTime)} at ${formatTime12Hour(dateTime)}";
  }

  // Relative time formatting
  static String formatRelativeTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 7) {
      return formatDate(dateTime);
    } else if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays == 1 ? '' : 's'} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours == 1 ? '' : 's'} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute${difference.inMinutes == 1 ? '' : 's'} ago';
    } else {
      return 'Just now';
    }
  }

  // Text formatting
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }

  static String capitalizeWords(String text) {
    if (text.isEmpty) return text;
    return text.split(' ').map((word) => capitalize(word)).join(' ');
  }

  static String camelCaseToSentence(String camelCase) {
    return camelCase
        .replaceAllMapped(RegExp(r'([A-Z])'), (match) => ' ${match.group(1)}')
        .trim();
  }

  static String truncateText(
    String text,
    int maxLength, {
    String suffix = '...',
  }) {
    if (text.length <= maxLength) return text;
    return text.substring(0, maxLength - suffix.length) + suffix;
  }

  // Number formatting
  static String formatNumber(double number, {int decimalPlaces = 2}) {
    return number.toStringAsFixed(decimalPlaces);
  }

  static String formatInteger(int number) {
    return _addCommas(number.toString());
  }

  static String formatDecimal(double number, {int decimalPlaces = 2}) {
    final formatted = number.toStringAsFixed(decimalPlaces);
    final parts = formatted.split('.');
    return '${_addCommas(parts[0])}.${parts[1]}';
  }

  static String formatCurrency(double amount, {String symbol = '₹'}) {
    return '$symbol${formatDecimal(amount, decimalPlaces: 2)}';
  }

  // Helper method to add commas to numbers
  static String _addCommas(String number) {
    final reversed = number.split('').reversed.toList();
    final List<String> result = [];

    for (int i = 0; i < reversed.length; i++) {
      if (i > 0 && i % 3 == 0) {
        result.add(',');
      }
      result.add(reversed[i]);
    }

    return result.reversed.join('');
  }

  static String formatPercentage(double value, {int decimalPlaces = 1}) {
    return '${(value * 100).toStringAsFixed(decimalPlaces)}%';
  }

  // Health and nutrition formatting
  static String formatWeight(double weightKg) {
    return '${weightKg.toStringAsFixed(1)} kg';
  }

  static String formatHeight(double heightCm) {
    final feet = (heightCm / 30.48).floor();
    final inches = ((heightCm % 30.48) / 2.54).round();
    return '${heightCm.toStringAsFixed(0)} cm (${feet}\'${inches}\")';
  }

  static String formatBMI(double bmi) {
    return bmi.toStringAsFixed(1);
  }

  static String formatCalories(double calories) {
    return '${calories.toStringAsFixed(0)} kcal';
  }

  static String formatMacronutrient(double grams, String nutrient) {
    return '${grams.toStringAsFixed(1)}g $nutrient';
  }

  static String formatWaterIntake(double liters) {
    return '${liters.toStringAsFixed(1)}L';
  }

  // BMI category formatting
  static String formatBMICategory(double bmi) {
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 25.0) return 'Normal weight';
    if (bmi < 30.0) return 'Overweight';
    return 'Obese';
  }

  // Dosha formatting
  static String formatDoshaBalance(Map<String, double> doshaScores) {
    final entries = doshaScores.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    final dominant = entries.first;
    if (dominant.value > 0.5) {
      return '${dominant.key} dominant';
    } else if (entries.length >= 2 &&
        (entries[0].value - entries[1].value).abs() < 0.1) {
      return '${entries[0].key}-${entries[1].key} combination';
    } else {
      return 'Balanced constitution';
    }
  }

  static String formatDoshaPercentage(double score) {
    return '${(score * 100).toStringAsFixed(0)}%';
  }

  // Phone number formatting
  static String formatPhoneNumber(String phoneNumber) {
    // Remove all non-digit characters
    final digits = phoneNumber.replaceAll(RegExp(r'[^\d]'), '');

    if (digits.length == 10) {
      // Format as (XXX) XXX-XXXX for 10-digit numbers
      return '(${digits.substring(0, 3)}) ${digits.substring(3, 6)}-${digits.substring(6)}';
    } else if (digits.length == 11 && digits.startsWith('1')) {
      // Format as +1 (XXX) XXX-XXXX for 11-digit numbers starting with 1
      return '+1 (${digits.substring(1, 4)}) ${digits.substring(4, 7)}-${digits.substring(7)}';
    } else {
      // Return original for other formats
      return phoneNumber;
    }
  }

  // Age formatting
  static String formatAge(int age) {
    return '$age year${age == 1 ? '' : 's'} old';
  }

  static String formatAgeFromBirthDate(DateTime birthDate) {
    final now = DateTime.now();
    int age = now.year - birthDate.year;
    if (now.month < birthDate.month ||
        (now.month == birthDate.month && now.day < birthDate.day)) {
      age--;
    }
    return formatAge(age);
  }

  // File size formatting
  static String formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024)
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }

  // Duration formatting
  static String formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);

    if (hours > 0) {
      return '${hours}h ${minutes}m';
    } else {
      return '${minutes}m';
    }
  }

  // List formatting
  static String formatList(
    List<String> items, {
    String separator = ', ',
    String lastSeparator = ' and ',
  }) {
    if (items.isEmpty) return '';
    if (items.length == 1) return items.first;
    if (items.length == 2) return '${items.first}$lastSeparator${items.last}';

    final allButLast = items.sublist(0, items.length - 1).join(separator);
    return '$allButLast$lastSeparator${items.last}';
  }

  // Meal time formatting
  static String formatMealTime(String mealTime) {
    switch (mealTime.toLowerCase()) {
      case 'early morning':
        return 'Early Morning (6:00 AM)';
      case 'breakfast':
        return 'Breakfast (7:30 AM)';
      case 'mid morning':
        return 'Mid Morning (10:00 AM)';
      case 'lunch':
        return 'Lunch (12:30 PM)';
      case 'evening snack':
        return 'Evening Snack (4:00 PM)';
      case 'dinner':
        return 'Dinner (7:00 PM)';
      case 'before bed':
        return 'Before Bed (9:00 PM)';
      default:
        return capitalizeWords(mealTime);
    }
  }

  // ID formatting (for display purposes)
  static String formatId(String id) {
    if (id.length > 8) {
      return '${id.substring(0, 4)}...${id.substring(id.length - 4)}';
    }
    return id;
  }

  // Remove special characters and format for search
  static String formatForSearch(String text) {
    return text
        .toLowerCase()
        .replaceAll(RegExp(r'[^\w\s]'), '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }
}
