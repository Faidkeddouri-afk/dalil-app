class Validators {
  Validators._();

  // Accepts +213 followed by 9 digits starting with 5, 6, or 7
  static String? phone(String? value) {
    if (value == null || value.isEmpty) return 'رقم الهاتف مطلوب';
    final clean = value.replaceAll(' ', '');
    final re = RegExp(r'^\+213[567]\d{8}$');
    if (!re.hasMatch(clean)) return 'أدخل رقم هاتف جزائري صحيح (+213)';
    return null;
  }

  static String? name(String? value) {
    if (value == null || value.trim().length < 2) return 'الاسم مطلوب (حرفان على الأقل)';
    return null;
  }

  static String? required(String? value) {
    if (value == null || value.trim().isEmpty) return 'هذا الحقل مطلوب';
    return null;
  }
}
