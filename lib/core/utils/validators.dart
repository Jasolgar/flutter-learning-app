/// Returns an error string if [value] is null or blank, null otherwise.
String? requiredField(String? value, {String fieldName = 'This field'}) {
  if (value == null || value.trim().isEmpty) {
    return '$fieldName is required';
  }
  return null;
}

/// Returns an error string if [value] is not a valid e-mail, null otherwise.
String? emailField(String? value) {
  if (value == null || value.trim().isEmpty) return 'Email is required';
  final regex = RegExp(r'^[\w\-.]+@([\w-]+\.)+[\w-]{2,4}$');
  if (!regex.hasMatch(value.trim())) return 'Enter a valid email address';
  return null;
}

/// Returns an error string if [value] has fewer than [min] characters.
String? minLengthField(String? value, int min) {
  if (value == null || value.length < min) {
    return 'Minimum $min characters required';
  }
  return null;
}

/// Runs [validators] in order and returns the first error, or null.
String? Function(String?) combineValidators(
  List<String? Function(String?)> validators,
) =>
    (String? value) {
      for (final v in validators) {
        final result = v(value);
        if (result != null) return result;
      }
      return null;
    };
