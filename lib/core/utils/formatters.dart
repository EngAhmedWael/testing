import '../constants/app_strings.dart';

abstract final class Formatters {
  /// 4000000 -> "4,000,000"
  static String number(num value) {
    return value
        .round()
        .toString()
        .replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => ',');
  }

  /// 4000000 -> "4,000,000 ج.م"
  static String price(num value) => '${number(value)} ${AppStrings.currency}';

  /// 8725 -> "8,725sqft"
  static String area(num value) => '${number(value)}sqft';

  static String daysAgo(int days) {
    if (days <= 0) return 'اليوم';
    if (days == 1) return 'منذ يوم';
    if (days == 2) return 'منذ يومين';
    if (days <= 10) return 'منذ $days أيام';
    return 'منذ $days يومًا';
  }

  /// "Gold Square" -> "GS"
  static String initials(String name) {
    final letters = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty)
        .take(2)
        .map((word) => word[0].toUpperCase());
    return letters.join();
  }
}
