String? validatePhoneNumber(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Phone number is required';
  }

  final phone = value.trim();

  // Simple pattern for 10-digit numbers (can be customized)
  final regex = RegExp(r'^[6-9]\d{9}$');

  if (!regex.hasMatch(phone)) {
    return 'Enter a valid 10-digit phone number';
  }

  return null; // valid
}
