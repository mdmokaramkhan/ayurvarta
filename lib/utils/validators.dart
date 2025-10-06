// lib/utils/validators.dart

import 'constants.dart';

class Validators {
  // Email validation
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }

    if (value.length > ValidationConstants.maxEmailLength) {
      return 'Email is too long';
    }

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9.!#$%&*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*$',
    );

    if (!emailRegex.hasMatch(value)) {
      return 'Enter a valid email address';
    }

    return null;
  }

  // Password validation with security requirements
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }

    if (value.length < ValidationConstants.minPasswordLength) {
      return 'Password must be at least ${ValidationConstants.minPasswordLength} characters';
    }

    if (value.length > ValidationConstants.maxPasswordLength) {
      return 'Password is too long';
    }

    // Check for at least one uppercase letter
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'Password must contain at least one uppercase letter';
    }

    // Check for at least one lowercase letter
    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return 'Password must contain at least one lowercase letter';
    }

    // Check for at least one number
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'Password must contain at least one number';
    }

    // Check for at least one special character
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
      return 'Password must contain at least one special character';
    }

    return null;
  }

  // Confirm password validation
  static String? validateConfirmPassword(String? value, String? password) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }

    if (value != password) {
      return 'Passwords do not match';
    }

    return null;
  }

  // Name validation
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name is required';
    }

    if (value.length < ValidationConstants.minNameLength) {
      return 'Name must be at least ${ValidationConstants.minNameLength} characters';
    }

    if (value.length > ValidationConstants.maxNameLength) {
      return 'Name is too long';
    }

    // Check for valid name characters (letters, spaces, hyphens, apostrophes)
    if (!RegExp(r"^[a-zA-Z\s\-'\.]+$").hasMatch(value)) {
      return 'Name can only contain letters, spaces, hyphens, and apostrophes';
    }

    return null;
  }

  // Phone number validation
  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }

    // Remove all non-digit characters for validation
    final digitsOnly = value.replaceAll(RegExp(r'[^\d]'), '');

    if (digitsOnly.length < 10) {
      return 'Phone number must be at least 10 digits';
    }

    if (digitsOnly.length > ValidationConstants.maxPhoneLength) {
      return 'Phone number is too long';
    }

    // Basic phone number format validation
    if (!RegExp(r'^[\+]?[1-9][\d]{0,15}$').hasMatch(digitsOnly)) {
      return 'Enter a valid phone number';
    }

    return null;
  }

  // Mobile number validation for Indian numbers (10 digits)
  static String? validateMobileNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Mobile number is required';
    }

    // Remove all non-digit characters
    final digitsOnly = value.replaceAll(RegExp(r'[^\d]'), '');

    if (digitsOnly.length != 10) {
      return 'Please enter a valid 10-digit mobile number';
    }

    // Check if starts with valid Indian mobile prefixes
    if (!RegExp(r'^[6-9]').hasMatch(digitsOnly)) {
      return 'Please enter a valid Indian mobile number';
    }

    return null;
  }

  // OTP validation
  static String? validateOTP(String? value) {
    if (value == null || value.isEmpty) {
      return 'OTP is required';
    }

    // Remove all non-digit characters
    final digitsOnly = value.replaceAll(RegExp(r'[^\d]'), '');

    if (digitsOnly.length != 6) {
      return 'OTP must be 6 digits';
    }

    return null;
  }

  // Age validation
  static String? validateAge(String? value) {
    if (value == null || value.isEmpty) {
      return 'Age is required';
    }

    final age = int.tryParse(value);
    if (age == null) {
      return 'Enter a valid age';
    }

    if (age < ValidationConstants.minAge || age > ValidationConstants.maxAge) {
      return 'Age must be between ${ValidationConstants.minAge} and ${ValidationConstants.maxAge}';
    }

    return null;
  }

  // Weight validation (in kg)
  static String? validateWeight(String? value) {
    if (value == null || value.isEmpty) {
      return 'Weight is required';
    }

    final weight = double.tryParse(value);
    if (weight == null) {
      return 'Enter a valid weight';
    }

    if (weight < ValidationConstants.minWeight ||
        weight > ValidationConstants.maxWeight) {
      return 'Weight must be between ${ValidationConstants.minWeight} and ${ValidationConstants.maxWeight} kg';
    }

    return null;
  }

  // Height validation (in cm)
  static String? validateHeight(String? value) {
    if (value == null || value.isEmpty) {
      return 'Height is required';
    }

    final height = double.tryParse(value);
    if (height == null) {
      return 'Enter a valid height';
    }

    if (height < ValidationConstants.minHeight ||
        height > ValidationConstants.maxHeight) {
      return 'Height must be between ${ValidationConstants.minHeight} and ${ValidationConstants.maxHeight} cm';
    }

    return null;
  }

  // BMI validation
  static String? validateBMI(double? bmi) {
    if (bmi == null) {
      return 'BMI calculation failed';
    }

    if (bmi < ValidationConstants.minBMI || bmi > ValidationConstants.maxBMI) {
      return 'BMI value seems unrealistic';
    }

    return null;
  }

  // Generic required field validation
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  // Numeric validation
  static String? validateNumeric(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }

    if (double.tryParse(value) == null) {
      return 'Enter a valid number for $fieldName';
    }

    return null;
  }

  // Range validation for numeric values
  static String? validateRange(
    String? value,
    String fieldName,
    double min,
    double max,
  ) {
    final numericError = validateNumeric(value, fieldName);
    if (numericError != null) return numericError;

    final numValue = double.parse(value!);
    if (numValue < min || numValue > max) {
      return '$fieldName must be between $min and $max';
    }

    return null;
  }

  // Calorie validation
  static String? validateCalories(String? value) {
    return validateRange(value, 'Calories', 0, 10000);
  }

  // Macronutrient validation (protein, carbs, fat in grams)
  static String? validateMacronutrient(String? value, String nutrientName) {
    return validateRange(value, nutrientName, 0, 1000);
  }

  // Water intake validation (in liters)
  static String? validateWaterIntake(String? value) {
    return validateRange(value, 'Water intake', 0, 10);
  }

  // Medical ID validation (optional field)
  static String? validateMedicalId(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Optional field
    }

    // Basic alphanumeric validation for medical IDs
    if (!RegExp(r'^[a-zA-Z0-9\-_]+$').hasMatch(value)) {
      return 'Medical ID can only contain letters, numbers, hyphens, and underscores';
    }

    if (value.length < 3 || value.length > 20) {
      return 'Medical ID must be between 3 and 20 characters';
    }

    return null;
  }

  // Allergy validation
  static String? validateAllergy(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Optional field
    }

    if (value.length > 100) {
      return 'Allergy description is too long';
    }

    return null;
  }

  // Notes validation
  static String? validateNotes(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Optional field
    }

    if (value.length > 500) {
      return 'Notes are too long (maximum 500 characters)';
    }

    return null;
  }

  // URL validation (for profile pictures, etc.)
  static String? validateUrl(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Optional field
    }

    final urlRegex = RegExp(
      r'^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$',
    );

    if (!urlRegex.hasMatch(value)) {
      return 'Enter a valid URL';
    }

    return null;
  }
}
