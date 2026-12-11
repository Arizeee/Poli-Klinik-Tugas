class FormValidators {
  static String? wajib(String? value, String label) {
    if (value == null || value.trim().isEmpty) return '$label wajib diisi.';
    return null;
  }

  static String? tanggal(String? value) {
    final wajibError = wajib(value, 'Tanggal lahir');
    if (wajibError != null) return wajibError;
    final text = value!.trim();
    final parsed = DateTime.tryParse(text);
    if (parsed == null || parsed.toIso8601String().substring(0, 10) != text) {
      return 'Gunakan tanggal yang valid dengan format YYYY-MM-DD.';
    }
    return null;
  }

  static String? email(String? value) {
    final wajibError = wajib(value, 'Email');
    if (wajibError != null) return wajibError;
    if (!RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(value!.trim())) {
      return 'Format email tidak valid.';
    }
    return null;
  }

  static String? password(String? value, {bool bolehKosong = false}) {
    if (bolehKosong && (value == null || value.isEmpty)) return null;
    if (value == null || value.length < 6) {
      return 'Password minimal 6 karakter.';
    }
    return null;
  }
}
