class Validators {
  static String? required(String? value, [String label = 'Field ini']) {
    if (value == null || value.trim().isEmpty) return '$label wajib diisi';
    return null;
  }
 
  static String? email(String? value) {
    if (value == null || value.isEmpty) return 'Email wajib diisi';
    if (!RegExp(r'^[\w\-\.]+@([\w\-]+\.)+[\w]{2,}$').hasMatch(value)) {
      return 'Format email tidak valid';
    }
    return null;
  }
 
  static String? password(String? value) {
    if (value == null || value.isEmpty) return 'Password wajib diisi';
    if (value.length < 8) return 'Password minimal 8 karakter';
    return null;
  }
 
  static String? confirmPassword(String? value, String original) {
    if (value != original) return 'Password tidak cocok';
    return null;
  }
}
 