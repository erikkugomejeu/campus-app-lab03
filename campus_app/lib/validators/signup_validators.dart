final RegExp _studentNoPattern = RegExp(r'^\d{4}-\d{5}$');
final RegExp _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

String? requiredField(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Required';
  }
  return null;
}

String? validateName(String? value) => requiredField(value);

String? validateEmail(String? value) {
  final req = requiredField(value);
  if (req != null) return req;
  if (!_emailPattern.hasMatch(value!.trim())) {
    return 'Enter a valid email address';
  }
  return null;
}

String? validateStudentNo(String? value) {
  final req = requiredField(value);
  if (req != null) return req;
  if (!_studentNoPattern.hasMatch(value!.trim())) {
    return 'Use the format 2024-12345';
  }
  return null;
}

String? validatePassword(String? value) {
  if (value == null || value.isEmpty) {
    return 'Required';
  }
  if (value.length < 8) {
    return 'Password must be at least 8 characters';
  }
  return null;
}

String? Function(String?) confirmPasswordValidator(String password) {
  return (String? value) {
    if (value == null || value.isEmpty) {
      return 'Required';
    }
    if (value != password) {
      return 'Passwords do not match';
    }
    return null;
  };
}