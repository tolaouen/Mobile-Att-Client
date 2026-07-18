class Validators {
  static String? required(String? value, String field) {
    if (value == null || value.trim().isEmpty) {
      return '$field is required';
    }
    return null;
  }

  static String? email(String? value) {
    final requiredResult = required(value, 'Email');
    if (requiredResult != null) {
      return requiredResult;
    }
    final emailPattern = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
    if (!emailPattern.hasMatch(value!.trim())) {
      return 'Enter a valid email';
    }
    return null;
  }

  static String? password(String? value) {
    final requiredResult = required(value, 'Password');
    if (requiredResult != null) {
      return requiredResult;
    }
    if (value!.trim().length < 8) {
      return 'Password must be at least 8 characters';
    }
    return null;
  }

  static String? reason(String? value) {
    final requiredResult = required(value, 'Reason');
    if (requiredResult != null) {
      return requiredResult;
    }
    if (value!.trim().length < 5) {
      return 'Reason must be at least 5 characters';
    }
    return null;
  }
}
