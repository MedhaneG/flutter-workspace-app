mixin FormValidationMixin {
  String? validateRequired(String? value, [String field = 'Field']) {
    if (value == null || value.trim().isEmpty) return '\$field is required';
    return null;
  }

  String? validateMinLength(String? value, int min, [String field = 'Field']) {
    if (value != null && value.length < min) return '\$field must be at least \$min characters';
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || !RegExp(r'^[\w-\.]+@[\w-]+\.[a-z]{2,}').hasMatch(value)) return 'Invalid email';
    return null;
  }
}
